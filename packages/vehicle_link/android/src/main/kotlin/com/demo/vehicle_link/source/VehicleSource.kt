package com.demo.vehicle_link.source

import com.demo.vehicle_link.DrivingScenario
import com.demo.vehicle_link.TelemetrySnapshot
import com.demo.vehicle_link.VehicleInfo

interface VehicleSource{
    val isConnected: Boolean
    val info: VehicleInfo
    fun connect(scenario: DrivingScenario)
    fun disconnect()
    fun snapshot(): TelemetrySnapshot
}