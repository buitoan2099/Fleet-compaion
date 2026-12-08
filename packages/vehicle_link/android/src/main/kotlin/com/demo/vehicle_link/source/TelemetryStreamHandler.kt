package com.demo.vehicle_link.source

import android.os.SystemClock
import com.demo.vehicle_link.PigeonEventSink
import com.demo.vehicle_link.StreamTelemetryStreamHandler
import com.demo.vehicle_link.TelemetrySnapshot
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import kotlin.time.Duration.Companion.milliseconds

/**
 * Đẩy [TelemetrySnapshot] lên Dart mỗi [periodMs] – chỉ khi có người nghe
 * (có [sink]) **và** nguồn đang kết nối.
 *
 * Mỗi tick lấy snapshot tại thời điểm đó (mới nhất), không xếp hàng, không gửi bù.
 * Chạy trong [scope] của plugin (Main) → detach huỷ scope là tự dừng.
 */
class TelemetryStreamHandler(
    private val scope: CoroutineScope,
    private val currentSource: () -> VehicleSource?,
    private var periodMs: Long = 200,
    private val now: () -> Long = SystemClock::elapsedRealtime,
) : StreamTelemetryStreamHandler() {
    private var sink: PigeonEventSink<TelemetrySnapshot>? = null
    private var job: Job? = null

    override fun onListen(p0: Any?, sink: PigeonEventSink<TelemetrySnapshot>) {
        this.sink = sink;
        start()
    }

    override fun onCancel(p0: Any?) {
        stop()
        sink = null;
    }

    fun start() {
        if (sink == null) return
        stop()
        job = scope.launch {
            var next = now()
            while (isActive) {
                val source = currentSource()
                if (source==null||!source.isConnected) break
                sink?.success(source.snapshot())
                // Mốc kế tiếp theo đồng hồ đơn điệu: không trôi nhịp; bị trễ thì
                // bắt đầu lại từ bây giờ, không bắn dồn các tick đã lỡ.
                val t = now()
                next = maxOf(periodMs+next,t)
                delay((next - t).milliseconds)
            }
        }
    }

    fun stop(){
        job?.cancel()
        job = null
    }

    /** Kẹp vào [100, 2000] ms thay vì báo lỗi: chu kỳ chỉ là tuỳ chọn, lệch thì dùng biên gần nhất. */
    fun setPeriod(periodMs: Long) {
        this.periodMs = periodMs.coerceIn(100L, 2000L)
        start()
    }
}