//
// Created by Văn Toàn on 2/12/26.
//

import Foundation

protocol VehicleSource: AnyObject {
    var isConnected: Bool {get}
    var info: VehicleInfo {get}
    func connect(scenario: DrivingScenario)
    func disconnect()
    func snapshot()->TelemetrySnapshot
}
