import Foundation
import UserNotifications

/// Thông báo cục bộ của chuyến đi trên iOS (iOS không có thông báo cố định như
/// foreground service Android):
/// - "Chuyến đi bị gián đoạn": mất quyền vị trí, lỗi ghi, app bị tắt khi đang ghi.
/// - "Đang ghi chuyến đi": chỉ khi app vào nền mà **không** có Live Activity
///   (iOS < 16.2 / người dùng tắt Live Activities); app mở lại → gỡ.
///
/// Bấm thông báo → [TripOpenRequest] → Dart mở màn đang ghi. Thiếu quyền thông
/// báo → hệ thống bỏ qua, không lỗi.
enum TripNotifier {
    static let recordingId = "vehicle_link.trip.recording"
    static let interruptedId = "vehicle_link.trip.interrupted"
    /// Đánh dấu trong `userInfo` để nhận ra thông báo của plugin khi bấm.
    static let openTripKey = "vehicle_link.openTrip"

    static func showRecording(title: String, text: String) {
        show(id: recordingId, title: title, text: text, sound: false)
    }

    static func showInterrupted(title: String, text: String) {
        remove(recordingId)
        show(id: interruptedId, title: title, text: text, sound: true)
    }

    static func remove(_ ids: String...) {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: ids)
        center.removeDeliveredNotifications(withIdentifiers: ids)
    }

    static func removeAll() {
        remove(recordingId, interruptedId)
    }

    static func isTripNotification(_ response: UNNotificationResponse) -> Bool {
        response.notification.request.content.userInfo[openTripKey] as? Bool == true
    }

    private static func show(id: String, title: String, text: String, sound: Bool) {
        guard !title.isEmpty else { return }
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = text
        content.userInfo = [openTripKey: true]
        if sound { content.sound = .default }
        if #available(iOS 15.0, *) {
            // Gián đoạn: hiện cả khi bật Tập trung (Focus) – tài xế cần biết đã ngừng ghi.
            content.interruptionLevel = sound ? .timeSensitive : .passive
        }
        // trigger nil = gửi ngay. Cùng id → thay thông báo cũ, không chồng.
        UNUserNotificationCenter.current().add(
            UNNotificationRequest(identifier: id, content: content, trigger: nil))
    }
}

/// Người dùng vừa bấm thông báo / Live Activity của chuyến đi. Dart đọc một lần
/// qua `consumeOpenTripRequest` (khi mở app và mỗi lần quay lại từ nền).
enum TripOpenRequest {
    /// Host của URL Live Activity (`<scheme>://open-trip`); scheme do app khai báo.
    static let urlHost = "open-trip"

    private(set) static var pending = false

    static func request() { pending = true }

    static func consume() -> Bool {
        defer { pending = false }
        return pending
    }

    static func matches(_ url: URL) -> Bool { url.host == urlHost }
}
