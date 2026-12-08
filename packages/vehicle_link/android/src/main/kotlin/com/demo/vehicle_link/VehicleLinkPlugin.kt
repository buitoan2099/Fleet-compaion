package com.demo.vehicle_link

import android.util.Log
import com.demo.vehicle_link.source.SimulatorSource
import com.demo.vehicle_link.source.TelemetryStreamHandler
import com.demo.vehicle_link.source.VehicleSource
import io.flutter.embedding.engine.plugins.FlutterPlugin
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancelChildren
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlin.coroutines.cancellation.CancellationException
import kotlin.time.Duration.Companion.milliseconds

/** VehicleLinkPlugin */
class VehicleLinkPlugin :
    FlutterPlugin,
    VehicleLinkHostApi {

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
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        VehicleLinkHostApi.setUp(binding.binaryMessenger, null)
        telemetryChannel?.setStreamHandler(null)
        telemetryChannel = null
        telemetryHandler.stop()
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
