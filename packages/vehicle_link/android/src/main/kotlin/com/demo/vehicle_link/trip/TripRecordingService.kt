package com.demo.vehicle_link.trip

import android.annotation.SuppressLint
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import android.util.Log
import androidx.core.app.NotificationChannelCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.app.ServiceCompat
import androidx.core.content.ContextCompat
import com.demo.vehicle_link.R
import com.demo.vehicle_link.TripConfig
import com.google.android.gms.location.LocationCallback
import com.google.android.gms.location.LocationRequest
import com.google.android.gms.location.LocationResult
import com.google.android.gms.location.LocationServices
import com.google.android.gms.location.Priority

/**
 * Foreground service (type location) ghi vị trí vào [TripJournal]. Sống độc lập
 * với Flutter engine: vuốt app khỏi danh sách gần đây vẫn ghi tiếp.
 */
class TripRecordingService : Service() {
    private val fused by lazy { LocationServices.getFusedLocationProviderClient(this) }
    private var tripId: String? = null

    private val callback = object : LocationCallback() {
        // Chạy trên TripRecorder.ioThread (looper truyền vào requestLocationUpdates).
        override fun onLocationResult(result: LocationResult) {
            val id = tripId ?: return
            result.locations.forEach { TripRecorder.record(this@TripRecordingService, id, it) }
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) { // nút Dừng trên thông báo
            TripRecorder.end(this)
            stopSelf()
            return START_NOT_STICKY
        }
        if (tripId != null) return START_STICKY // đã chạy, lệnh start lặp lại

        // intent == null: hệ thống khởi động lại sau khi kill (START_STICKY).
        val (id, config) = TripRecorder.resume(this) ?: run {
            stopSelf()
            return START_NOT_STICKY
        }
        if (!LocationPermissions.hasForeground(this)) {
            TripRecorder.markInterrupted(this, "permission")
            stopSelf()
            return START_NOT_STICKY
        }
        try {
            startInForeground(config)
        } catch (e: RuntimeException) {
            // Android 12+: không được bắt đầu FGS vị trí từ nền khi thiếu quyền nền;
            // Android 14+: SecurityException nếu type không khớp quyền.
            Log.e(TAG, "startForeground thất bại", e)
            TripRecorder.markInterrupted(this, "error")
            stopSelf()
            return START_NOT_STICKY
        }
        tripId = id
        startLocationUpdates(config)
        TripRecorder.notifyStatus(this)
        return START_STICKY
    }

    private fun startInForeground(config: TripConfig) {
        val manager = NotificationManagerCompat.from(this)
        manager.createNotificationChannel(
            NotificationChannelCompat.Builder(CHANNEL_ID, NotificationManagerCompat.IMPORTANCE_LOW)
                .setName(config.notificationTitle)
                .build(),
        )
        // Bấm → mở thẳng màn chuyến đi đang ghi.
        val open = TripOpenIntent.pending(this, OPEN_REQUEST_CODE)
        val stop = PendingIntent.getService(
            this,
            1,
            Intent(this, TripRecordingService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val notification = NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_trip_notification)
            .setContentTitle(config.notificationTitle)
            .setContentText(config.notificationText)
            .setOngoing(true)
            .setContentIntent(open)
            .addAction(0, config.stopLabel, stop)
            // Android 12+ mặc định hoãn hiện thông báo FGS 10 s – tài xế cần thấy ngay.
            .setForegroundServiceBehavior(NotificationCompat.FOREGROUND_SERVICE_IMMEDIATE)
            .build()
        ServiceCompat.startForeground(
            this,
            NOTIFICATION_ID,
            notification,
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION
            } else {
                0
            },
        )
    }

    @SuppressLint("MissingPermission") // đã kiểm hasForeground ở onStartCommand
    private fun startLocationUpdates(config: TripConfig) {
        val request = LocationRequest.Builder(Priority.PRIORITY_HIGH_ACCURACY, config.intervalMs)
            .setMinUpdateDistanceMeters(config.distanceFilterM.toFloat())
            .setWaitForAccurateLocation(false)
            .build()
        fused.requestLocationUpdates(request, callback, TripRecorder.ioThread.looper)
    }

    override fun onDestroy() {
        fused.removeLocationUpdates(callback)
        tripId = null
        super.onDestroy()
    }

    companion object {
        private const val TAG = "TripRecordingService"
        const val ACTION_STOP = "com.demo.vehicle_link.STOP_TRIP"
        private const val CHANNEL_ID = "trip_recording"
        private const val NOTIFICATION_ID = 1042
        private const val OPEN_REQUEST_CODE = 2 // 1 = nút Dừng

        /** Phải gọi khi app đang hiển thị (Android 12+ chặn FGS khởi động từ nền). */
        fun start(context: Context) =
            ContextCompat.startForegroundService(context, Intent(context, TripRecordingService::class.java))

        /** onDestroy gỡ cập nhật vị trí; FGS tự gỡ thông báo khi service dừng. */
        fun stop(context: Context) {
            context.stopService(Intent(context, TripRecordingService::class.java))
        }
    }
}
