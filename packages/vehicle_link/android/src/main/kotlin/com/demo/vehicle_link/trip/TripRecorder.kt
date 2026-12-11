package com.demo.vehicle_link.trip

import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.location.Location
import android.os.Handler
import android.os.HandlerThread
import android.os.Looper
import android.util.Log
import androidx.core.content.edit
import com.demo.vehicle_link.TrackPoint
import com.demo.vehicle_link.TripConfig
import com.demo.vehicle_link.TripState
import com.demo.vehicle_link.TripStatus
import java.io.File
import java.io.IOException
import java.util.UUID

/**
 * Trạng thái chuyến của cả process: dùng chung cho [TripRecordingService] (không
 * có Flutter engine) và plugin (có engine, attach / detach nhiều lần).
 *
 * Trạng thái bền nằm trong SharedPreferences để sống qua process chết; điểm nằm
 * trong [TripJournal]. Mọi truy cập journal chạy trên [ioHandler] → không cần khoá.
 */
object TripRecorder {
    interface Listener {
        /** Main thread. Điểm đã nằm trên đĩa trước khi được báo. */
        fun onPoint(point: TrackPoint)

        /** Main thread. `null` = không còn chuyến. */
        fun onStatusChanged(status: TripStatus?)
    }

    private const val TAG = "TripRecorder"
    private const val PREFS = "vehicle_link_trip"
    private const val K_ID = "tripId"
    private const val K_STARTED = "startedAt"
    private const val K_REASON = "reason"
    private const val K_INTERVAL = "intervalMs"
    private const val K_DISTANCE = "distanceFilterM"
    private const val K_TITLE = "title"
    private const val K_TEXT = "text"
    private const val K_STOP = "stop"
    private const val K_INT_TITLE = "interruptedTitle"
    private const val K_INT_TEXT = "interruptedText"
    private const val K_PAUSED = "pausedMs"
    private const val K_STOPPED_AT = "interruptedAt"
    private const val K_ALIVE = "aliveAt"
    private const val JOURNAL_EXT = ".journal"

    /**
     * Chu kỳ ghi "còn sống" khi đang ghi. Process bị kill không kịp báo gì → giờ
     * dừng ghi ước lượng = nhịp cuối (hoặc điểm cuối, lấy cái sau) → sai tối đa
     * một chu kỳ. Ghi prefs mỗi 30 s: rẻ, không đáng kể pin.
     */
    private const val HEARTBEAT_MS = 30_000L

    private val main = Handler(Looper.getMainLooper())
    private val listeners = mutableSetOf<Listener>()

    /** Thread riêng cho callback vị trí + ghi file: không chặn main thread. */
    val ioThread: HandlerThread by lazy { HandlerThread("trip-recorder").apply { start() } }
    val ioHandler: Handler by lazy { Handler(ioThread.looper) }

    /** Chỉ đụng trên ioThread. */
    private var journal: TripJournal? = null

    @Volatile
    private var appContext: Context? = null

    /** Chạy trên ioThread khi đang ghi: lưu giờ "còn sống" ([HEARTBEAT_MS]). */
    private val heartbeat = object : Runnable {
        override fun run() {
            val context = appContext ?: return
            if (activeTripId == null) return
            prefs(context).edit { putLong(K_ALIVE, System.currentTimeMillis()) }
            ioHandler.postDelayed(this, HEARTBEAT_MS)
        }
    }

    /**
     * Chuyến đang được ghi TRONG process này. Process mới (sau khi bị kill) thì null
     * dù prefs còn chuyến → đó là dấu hiệu bị gián đoạn.
     */
    @Volatile
    var activeTripId: String? = null
        private set

    fun addListener(l: Listener) {
        listeners += l
    }

    fun removeListener(l: Listener) {
        listeners -= l
    }

    fun journalDir(context: Context) = File(context.filesDir, "trips")

    private fun prefs(context: Context): SharedPreferences =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    // ---------- trạng thái ----------

    fun current(context: Context): TripStatus? {
        val p = prefs(context)
        val id = p.getString(K_ID, null) ?: return null
        val journal = TripJournal.forTrip(journalDir(context), id)
        var reason = p.getString(K_REASON, null)
        if (reason == null && activeTripId != id) {
            // Prefs nói đang ghi mà process này không ghi → process đã chết và
            // service không được khởi động lại. Giờ chết không biết → lần cuối
            // còn ghi được (nhịp sống / điểm cuối).
            reason = if (LocationPermissions.hasForeground(context)) "killed" else "permission"
            p.edit(commit = true) {
                putString(K_REASON, reason)
                putLong(K_STOPPED_AT, lastAlive(p, journal))
            }
        }
        return TripStatus(
            tripId = id,
            startedAtMs = p.getLong(K_STARTED, 0),
            lastSeq = journal.lastSeq,
            state = if (reason == null) TripState.RECORDING else TripState.INTERRUPTED,
            pausedMs = p.getLong(K_PAUSED, 0),
            reason = reason,
            interruptedAtMs = if (reason == null) null else stoppedAt(p, journal),
        )
    }

    /** Lần cuối chắc chắn còn ghi: nhịp sống, điểm cuối, giờ bắt đầu – lấy cái muộn nhất. */
    private fun lastAlive(p: SharedPreferences, journal: TripJournal): Long =
        maxOf(p.getLong(K_ALIVE, 0), journal.lastTimestampMs ?: 0, p.getLong(K_STARTED, 0))
            .coerceAtMost(System.currentTimeMillis())

    /** Giờ dừng ghi đã lưu; chuyến gián đoạn từ bản cũ (chưa lưu) → ước lượng. */
    private fun stoppedAt(p: SharedPreferences, journal: TripJournal): Long =
        if (p.contains(K_STOPPED_AT)) p.getLong(K_STOPPED_AT, 0) else lastAlive(p, journal)

    private fun startHeartbeat(context: Context) {
        appContext = context.applicationContext
        ioHandler.removeCallbacks(heartbeat)
        ioHandler.postDelayed(heartbeat, HEARTBEAT_MS)
    }

    private fun stopHeartbeat() = ioHandler.removeCallbacks(heartbeat)

    /** Ghi chuyến mới vào prefs; commit đồng bộ vì service đọc ngay sau đó. */
    fun begin(context: Context, config: TripConfig): String {
        val id = UUID.randomUUID().toString()
        val now = System.currentTimeMillis()
        prefs(context).edit(commit = true) {
            clear()
            putString(K_ID, id)
            putLong(K_STARTED, now)
            putLong(K_ALIVE, now)
            putConfig(config)
        }
        activeTripId = id
        startHeartbeat(context)
        TripInterruptedNotification.cancel(context)
        return id
    }

    /**
     * Mở lại chuyến đang gián đoạn để ghi tiếp: giữ id, giờ bắt đầu, journal
     * (seq nối tiếp `lastSeq`); bỏ lý do gián đoạn, cập nhật cấu hình; khoảng từ
     * lúc dừng ghi tới giờ cộng vào thời gian dừng (đồng hồ chuyến không đếm). Trả lý do cũ
     * (để [markInterrupted] trả lại nếu service không chạy được); null = không có
     * chuyến gián đoạn.
     */
    fun reopen(context: Context, config: TripConfig): String? {
        val p = prefs(context)
        val id = p.getString(K_ID, null) ?: return null
        val reason = p.getString(K_REASON, null) ?: return null
        val now = System.currentTimeMillis()
        val stopped = stoppedAt(p, TripJournal.forTrip(journalDir(context), id))
        p.edit(commit = true) {
            remove(K_REASON)
            remove(K_STOPPED_AT)
            putLong(K_PAUSED, p.getLong(K_PAUSED, 0) + (now - stopped).coerceAtLeast(0))
            putLong(K_ALIVE, now)
            putConfig(config)
        }
        activeTripId = id
        startHeartbeat(context)
        TripInterruptedNotification.cancel(context)
        return reason
    }

    private fun SharedPreferences.Editor.putConfig(config: TripConfig) {
        putLong(K_INTERVAL, config.intervalMs)
        putFloat(K_DISTANCE, config.distanceFilterM.toFloat())
        putString(K_TITLE, config.notificationTitle)
        putString(K_TEXT, config.notificationText)
        putString(K_STOP, config.stopLabel)
        putString(K_INT_TITLE, config.interruptedTitle)
        putString(K_INT_TEXT, config.interruptedText)
    }

    /**
     * Service gọi khi chạy (lần đầu hoặc hệ thống khởi động lại sau khi kill):
     * nhận lại chuyến còn đang ghi. null = không có gì để ghi tiếp.
     */
    fun resume(context: Context): Pair<String, TripConfig>? {
        val p = prefs(context)
        val id = p.getString(K_ID, null) ?: return null
        if (p.getString(K_REASON, null) != null) return null
        val now = System.currentTimeMillis()
        val gap = now - p.getLong(K_ALIVE, now)
        // Hệ thống khởi động lại service sau khi kill (START_STICKY): khoảng
        // process chết không ghi được → không tính vào thời gian chuyến. Gap
        // ≤ 2 nhịp = process vẫn sống (vd service start lại trong cùng process).
        if (gap > 2 * HEARTBEAT_MS) {
            p.edit(commit = true) { putLong(K_PAUSED, p.getLong(K_PAUSED, 0) + gap) }
        }
        p.edit { putLong(K_ALIVE, now) }
        val config = TripConfig(
            intervalMs = p.getLong(K_INTERVAL, 1000),
            distanceFilterM = p.getFloat(K_DISTANCE, 10f).toDouble(),
            notificationTitle = p.getString(K_TITLE, null) ?: "",
            notificationText = p.getString(K_TEXT, null) ?: "",
            stopLabel = p.getString(K_STOP, null) ?: "",
            interruptedTitle = p.getString(K_INT_TITLE, null) ?: "",
            interruptedText = p.getString(K_INT_TEXT, null) ?: "",
        )
        activeTripId = id
        startHeartbeat(context)
        return id to config
    }

    /**
     * Gọi khi đang ghi mà không ghi tiếp được (service phát hiện mất quyền, lỗi ghi đĩa…)
     * → báo cả Dart (nếu có engine) lẫn người dùng (thông báo hệ thống). Lý do "killed"
     * chỉ biết khi mở app ([current]) → không cần thông báo.
     */
    fun markInterrupted(context: Context, reason: String, showNotification: Boolean = true) {
        val p = prefs(context)
        if (p.getString(K_ID, null) == null) return
        p.edit(commit = true) {
            putString(K_REASON, reason)
            putLong(K_STOPPED_AT, System.currentTimeMillis())
        }
        activeTripId = null
        stopHeartbeat()
        closeJournal()
        notifyStatus(context)
        // Người dùng đang mở app (ghi tiếp thất bại) → lỗi hiện trong app, không cần thông báo.
        if (!showNotification) return
        TripInterruptedNotification.show(
            context,
            p.getString(K_INT_TITLE, null) ?: "",
            p.getString(K_INT_TEXT, null) ?: "",
        )
    }

    /** Kết thúc chuyến: xoá trạng thái, GIỮ journal (Dart còn đọc / nhập DB). */
    fun end(context: Context) {
        prefs(context).edit(commit = true) { clear() }
        TripInterruptedNotification.cancel(context)
        activeTripId = null
        stopHeartbeat()
        closeJournal()
        main.post { listeners.forEach { it.onStatusChanged(null) } }
    }

    fun notifyStatus(context: Context) {
        val status = current(context)
        main.post { listeners.forEach { it.onStatusChanged(status) } }
    }

    // ---------- điểm (trên ioThread) ----------

    fun record(context: Context, tripId: String, loc: Location) {
        // Callback đến muộn sau khi đã dừng → bỏ, không mở lại journal.
        if (tripId != activeTripId) return
        val point = try {
            val j = journal ?: TripJournal.forTrip(journalDir(context), tripId).also { journal = it }
            j.append(
                lat = loc.latitude,
                lng = loc.longitude,
                speedMps = if (loc.hasSpeed()) loc.speed.toDouble() else null,
                headingDeg = if (loc.hasBearing()) loc.bearing.toDouble() else null,
                accuracyM = if (loc.hasAccuracy()) loc.accuracy.toDouble() else null,
                timestampMs = loc.time,
            )
        } catch (e: IOException) {
            // Không ghi được (đầy bộ nhớ…) → dừng và báo, không im lặng mất điểm.
            Log.e(TAG, "Ghi journal thất bại", e)
            markInterrupted(context, "error")
            context.stopService(Intent(context, TripRecordingService::class.java))
            return
        }
        main.post { listeners.forEach { it.onPoint(point) } }
    }

    /** Gọi trên ioThread. FileOutputStream không đệm → đọc thấy cả điểm vừa ghi. */
    fun readAfter(context: Context, tripId: String, afterSeq: Long, limit: Int): List<TrackPoint> =
        TripJournal.forTrip(journalDir(context), tripId).readAfter(afterSeq, limit)

    /** Id các chuyến còn file journal. Gọi trên ioThread. */
    fun listJournals(context: Context): List<String> =
        journalDir(context).listFiles { f -> f.name.endsWith(JOURNAL_EXT) }
            ?.map { it.name.removeSuffix(JOURNAL_EXT) }
            .orEmpty()

    /**
     * Xoá journal của chuyến đã kết thúc. Gọi trên ioThread (cùng thread ghi → không
     * xoá giữa lúc đang append). Trả false nếu chuyến còn trong prefs (đang ghi hoặc
     * gián đoạn chưa kết thúc) – điểm có thể còn được ghi / chưa được nhập hết.
     */
    fun deleteJournal(context: Context, tripId: String): Boolean {
        if (prefs(context).getString(K_ID, null) == tripId) return false
        File(journalDir(context), tripId + JOURNAL_EXT).delete()
        return true
    }

    private fun closeJournal() {
        ioHandler.post {
            try {
                journal?.close()
            } catch (e: IOException) {
                Log.w(TAG, "Đóng journal thất bại", e)
            }
            journal = null
        }
    }
}
