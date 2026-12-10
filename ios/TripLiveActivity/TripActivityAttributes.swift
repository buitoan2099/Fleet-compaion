import ActivityKit
import Foundation

/// Dữ liệu Live Activity "Đang ghi chuyến đi".
///
/// PHẢI giống hệt bản trong plugin
/// (`packages/vehicle_link/ios/vehicle_link/Sources/vehicle_link/LiveActivity/TripActivityAttributes.swift`):
/// plugin (tạo / cập nhật activity) và extension này (vẽ giao diện) là 2 module
/// khác nhau, ActivityKit ghép chúng theo **tên kiểu** và dữ liệu Codable.
/// Đổi một bên → đổi cả bên kia.
@available(iOS 16.1, *)
struct TripActivityAttributes: ActivityAttributes {
    /// Phần đổi theo thời gian – mỗi lần cập nhật gửi lại cả struct.
    struct ContentState: Codable, Hashable {
        var distanceKm: Double
        /// `nil` = chưa có tín hiệu GPS.
        var speedKmh: Double?
        var interrupted: Bool
    }

    /// Phần cố định trong cả activity. Đồng hồ chạy bằng `Text(timerInterval:)`
    /// từ [startedAt] → không cần cập nhật mỗi giây.
    var startedAt: Date
    /// Chữ theo ngôn ngữ app (Dart truyền qua `TripConfig`).
    var title: String
    var interruptedTitle: String
    var interruptedText: String
}
