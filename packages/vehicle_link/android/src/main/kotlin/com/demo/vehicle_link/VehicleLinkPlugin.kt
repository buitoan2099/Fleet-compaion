package com.demo.vehicle_link

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.Settings
import android.util.Log
import androidx.core.app.ActivityCompat
import com.demo.vehicle_link.source.SimulatorSource
import com.demo.vehicle_link.source.TelemetryStreamHandler
import com.demo.vehicle_link.source.VehicleSource
import com.demo.vehicle_link.trip.LocationPermissions
import com.demo.vehicle_link.trip.NotificationPermissions
import com.demo.vehicle_link.trip.TrackPointStreamHandler
import com.demo.vehicle_link.trip.TripRecorder
import com.demo.vehicle_link.trip.TripRecordingService
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.PluginRegistry
import kotlinx.coroutines.CancellableContinuation
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancelChildren
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlin.coroutines.resume
import kotlin.coroutines.resumeWithException
import kotlin.coroutines.cancellation.CancellationException
import kotlin.time.Duration.Companion.milliseconds

/** VehicleLinkPlugin */
class VehicleLinkPlugin :
    FlutterPlugin,
    ActivityAware,
    PluginRegistry.RequestPermissionsResultListener,
    TripRecorder.Listener,
    VehicleLinkHostApi {

    private lateinit var context: Context
    private var activity: ActivityPluginBinding? = null
    private var pendingPermission: CancellableContinuation<LocationPermissionStatus>? = null
    private var pendingNotification: CancellableContinuation<NotificationAccess>? = null
    private val trackPointHandler = TrackPointStreamHandler()
    private var trackPointChannel: StreamTrackPointsEventChannel? = null

    private var source: VehicleSource? = null
    private var flutterApi: VehicleLinkFlutterApi? = null

    /** Scope chạy trên main thread, sống cùng plugin; huỷ khi engine tháo plugin. */
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main)

    private val telemetryHandler = TelemetryStreamHandler(scope, { source })
    private var telemetryChannel: StreamTelemetryEventChannel? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        VehicleLinkHostApi.setUp(binding.binaryMessenger, this)
        flutterApi = VehicleLinkFlutterApi(binding.binaryMessenger)
        telemetryChannel = StreamTelemetryStreamHandler.register(binding.binaryMessenger,telemetryHandler)
        context = binding.applicationContext
        trackPointChannel = StreamTrackPointsStreamHandler.register(binding.binaryMessenger, trackPointHandler)
        TripRecorder.addListener(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        VehicleLinkHostApi.setUp(binding.binaryMessenger, null)
        telemetryChannel?.setStreamHandler(null)
        telemetryChannel = null
        telemetryHandler.stop()
        // KHÔNG dừng chuyến: service ghi độc lập với engine.
        TripRecorder.removeListener(this)
        trackPointChannel?.setStreamHandler(null)
        trackPointChannel = null
        scope.coroutineContext.cancelChildren()
        source?.disconnect()
        source = null
        flutterApi = null
    }

    // ---------- VehicleLinkHostApi ----------
    override suspend fun connect(
        source: SourceType,
        scenario: DrivingScenario,
    ) {
        if(source == SourceType.BLE){
            throw FlutterError("NOT_SUPPORTED", "BLE chưa hỗ trợ", null)
        }
        delay(600.milliseconds)
        this.source?.disconnect()
        val sim = SimulatorSource().apply { connect(scenario) }
        this.source = sim
        notifyConnection(true, null)
        telemetryHandler.start()
    }

    override fun disconnect() {
        telemetryHandler.stop()
        source?.disconnect()
        source = null
        notifyConnection(false, "user")
    }

    override fun isConnected(): Boolean {
        return source?.isConnected == true
    }

    override suspend fun getVehicleInfo(): VehicleInfo {
        return requireSource().info
    }
    override suspend fun readTelemetry(): TelemetrySnapshot {
        return  requireSource().snapshot()
    }

    override fun setTelemetryPeriod(periodMs: Long) {
        telemetryHandler.setPeriod(periodMs)
    }

    // ---------- Quyền vị trí ----------

    override fun checkLocationPermission(): LocationPermissionStatus =
        LocationPermissions.status(context)

    override suspend fun requestLocationPermission(background: Boolean): LocationPermissionStatus {
        val binding = activity ?: throw FlutterError("NO_ACTIVITY", "Không có Activity để xin quyền", null)
        if (pendingPermission != null) {
            throw FlutterError("REQUEST_IN_PROGRESS", "Đang chờ kết quả xin quyền", null)
        }
        val permissions = LocationPermissions.permissionsFor(context, background)
            ?: return LocationPermissions.status(context)
        return suspendCancellableCoroutine { cont ->
            pendingPermission = cont
            cont.invokeOnCancellation { pendingPermission = null }
            ActivityCompat.requestPermissions(binding.activity, permissions, LocationPermissions.REQUEST_CODE)
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ): Boolean = when (requestCode) {
        LocationPermissions.REQUEST_CODE -> {
            finishPermissionRequest()
            true
        }
        NotificationPermissions.REQUEST_CODE -> {
            finishNotificationRequest()
            true
        }
        else -> false
    }

    private fun finishPermissionRequest() {
        val cont = pendingPermission ?: return
        pendingPermission = null
        if (cont.isActive) cont.resume(LocationPermissions.afterRequest(context, activity?.activity))
    }

    // ---------- Quyền thông báo ----------

    override suspend fun checkNotificationPermission(): NotificationAccess =
        NotificationPermissions.status(context)

    override suspend fun requestNotificationPermission(): NotificationAccess {
        val permissions = NotificationPermissions.permissionsToRequest(context)
            ?: return NotificationPermissions.status(context)
        val binding = activity ?: throw FlutterError("NO_ACTIVITY", "Không có Activity để xin quyền", null)
        if (pendingNotification != null) {
            throw FlutterError("REQUEST_IN_PROGRESS", "Đang chờ kết quả xin quyền", null)
        }
        // Đã bị chặn: hệ thống trả kết quả ngay, không hiện hộp thoại → gọi lại vô hại.
        return suspendCancellableCoroutine { cont ->
            pendingNotification = cont
            cont.invokeOnCancellation { pendingNotification = null }
            ActivityCompat.requestPermissions(binding.activity, permissions, NotificationPermissions.REQUEST_CODE)
        }
    }

    private fun finishNotificationRequest() {
        val cont = pendingNotification ?: return
        pendingNotification = null
        if (cont.isActive) cont.resume(NotificationPermissions.afterRequest(context, activity?.activity))
    }

    override fun openAppSettings() {
        val intent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.fromParts("package", context.packageName, null))
        val act = activity?.activity
        if (act != null) act.startActivity(intent)
        else context.startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
    }

    // ---------- Chuyến đi ----------

    override suspend fun startTrip(config: TripConfig): String {
        if (TripRecorder.current(context)?.state == TripState.RECORDING) {
            throw FlutterError("TRIP_ACTIVE", "Đang có chuyến đang ghi", null)
        }
        val p = LocationPermissions.status(context)
        if (p.access == LocationAccess.DENIED || p.access == LocationAccess.DENIED_FOREVER) {
            throw FlutterError("PERMISSION_DENIED", "Chưa có quyền vị trí", null)
        }
        if (!p.serviceEnable) throw FlutterError("GPS_OFF", "Dịch vụ vị trí đang tắt", null)
        val id = TripRecorder.begin(context, config)
        try {
            TripRecordingService.start(context)
        } catch (e: IllegalStateException) {
            // Android 12+: ForegroundServiceStartNotAllowedException khi app không hiển thị.
            TripRecorder.end(context)
            throw FlutterError("START_FAILED", e.message, null)
        }
        TripRecorder.notifyStatus(context)
        return id
    }

    override suspend fun stopTrip() {
        TripRecordingService.stop(context)
        TripRecorder.end(context) // cả khi chuyến đang interrupted (không có service)
    }

    override fun currentTrip(): TripStatus? = TripRecorder.current(context)

    override suspend fun readTrackPoints(tripId: String, afterSeq: Long, limit: Long): List<TrackPoint> =
        // Chạy trên thread ghi: không tranh journal với TripRecorder.record, không chặn main.
        onTripIo { TripRecorder.readAfter(context, tripId, afterSeq, limit.toInt()) }

    override suspend fun listTripJournals(): List<String> = onTripIo { TripRecorder.listJournals(context) }

    override suspend fun deleteTripJournal(tripId: String) {
        val deleted = onTripIo { TripRecorder.deleteJournal(context, tripId) }
        if (!deleted) throw FlutterError("TRIP_ACTIVE", "Chuyến chưa kết thúc, không xoá journal", null)
    }

    /** Chạy [block] trên ioThread của TripRecorder, trả kết quả về coroutine. */
    private suspend fun <T> onTripIo(block: () -> T): T =
        suspendCancellableCoroutine { cont ->
            TripRecorder.ioHandler.post {
                try {
                    cont.resume(block())
                } catch (e: Exception) {
                    cont.resumeWithException(e)
                }
            }
        }

    // ---------- TripRecorder.Listener (main thread) ----------

    override fun onPoint(point: TrackPoint) = trackPointHandler.send(point)

    override fun onStatusChanged(status: TripStatus?) {
        scope.launch {
            try {
                flutterApi?.onTripStatusChanged(status)
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                Log.w("VehicleLink", "Gửi trạng thái chuyến thất bại", e)
            }
        }
    }

    // ---------- ActivityAware ----------

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding
        binding.addRequestPermissionsResultListener(this)
    }

    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) =
        onAttachedToActivity(binding)

    override fun onDetachedFromActivity() {
        activity?.removeRequestPermissionsResultListener(this)
        activity = null
        finishPermissionRequest() // không để Dart chờ mãi
        finishNotificationRequest()
    }

    private fun requireSource(): VehicleSource {
        val s = source
        if (s == null || !s.isConnected) {
            throw FlutterError("NOT_CONNECTED", "Chưa kết nối xe", null)
        }
        return s
    }

    private fun notifyConnection(connected: Boolean, reason: String?) {
        scope.launch {
            try {
                flutterApi?.onConnectionChanged(connected, reason)
            } catch (e: CancellationException) {
                throw e                       // bị huỷ (engine tháo plugin) không phải lỗi → ném lại
            } catch (e: Exception) {
                Log.w("VehicleLink", "Gửi trạng thái kết nối thất bại", e)
            }
        }
    }
}
