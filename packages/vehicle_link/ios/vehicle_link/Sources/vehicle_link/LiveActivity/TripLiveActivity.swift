import ActivityKit
import Foundation

/// Live Activity khi ghi chuyến (iOS 16.2+): màn khoá + Dynamic Island hiện
/// "Đang ghi · đồng hồ · km · km/h"; bấm → mở app ở màn đang ghi (widgetURL).
///
/// iOS < 16.2 hoặc người dùng tắt Live Activities → không có gì xảy ra,
/// [TripNotifier] hiện thông báo thay thế khi app vào nền.
/// Chỉ gọi trên main thread (cùng TripRecorder).
final class TripLiveActivity {
    static let shared = TripLiveActivity()

    /// ActivityKit giới hạn số lần cập nhật; số km đổi chậm → 5 s / lần là đủ.
    private static let minUpdateInterval: TimeInterval = 5
    private var lastUpdate: Date?

    private init() {}

    /// Đang có activity hiển thị (để quyết định có cần thông báo thay thế không).
    var isActive: Bool {
        guard #available(iOS 16.2, *) else { return false }
        return Activity<TripActivityAttributes>.activities.contains {
            $0.activityState == .active
        }
    }

    /// Bắt đầu / ghi tiếp chuyến. Phải gọi khi app đang mở (iOS chỉ cho tạo
    /// activity từ foreground). Activity cũ (chuyến trước, app bị tắt) bị đóng.
    func start(startedAt: Date, title: String, interruptedTitle: String, interruptedText: String,
               distanceKm: Double) {
        guard #available(iOS 16.2, *) else { return }
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
        endAll()
        let attributes = TripActivityAttributes(
            startedAt: startedAt, title: title,
            interruptedTitle: interruptedTitle, interruptedText: interruptedText)
        let state = TripActivityAttributes.ContentState(
            distanceKm: distanceKm, speedKmh: nil, interrupted: false)
        do {
            _ = try Activity.request(
                attributes: attributes, content: ActivityContent(state: state, staleDate: nil))
            lastUpdate = Date()
        } catch {
            // Hết lượt / bị tắt trong Cài đặt: không chặn việc ghi chuyến.
            NSLog("TripLiveActivity: không tạo được activity: \(error)")
        }
    }

    /// Số liệu mới. Bỏ qua nếu vừa cập nhật < 5 s trước (trừ [force]).
    func update(distanceKm: Double, speedKmh: Double?, force: Bool = false) {
        guard #available(iOS 16.2, *) else { return }
        let now = Date()
        if !force, let last = lastUpdate, now.timeIntervalSince(last) < Self.minUpdateInterval {
            return
        }
        lastUpdate = now
        push(.init(distanceKm: distanceKm, speedKmh: speedKmh, interrupted: false))
    }

    /// Chuyến gián đoạn: giữ activity (người dùng thấy và bấm mở app để ghi tiếp).
    /// [wait] = chặn tối đa 1 s cho xong (app sắp bị tắt – task async sẽ không kịp chạy).
    func markInterrupted(distanceKm: Double, wait: Bool = false) {
        guard #available(iOS 16.2, *) else { return }
        let done = push(.init(distanceKm: distanceKm, speedKmh: nil, interrupted: true))
        if wait { _ = done.wait(timeout: .now() + 1) }
    }

    /// Kết thúc chuyến → gỡ activity ngay.
    func endAll() {
        guard #available(iOS 16.2, *) else { return }
        for activity in Activity<TripActivityAttributes>.activities {
            Task { await activity.end(nil, dismissalPolicy: .immediate) }
        }
    }

    /// Mở app: activity còn sót có thể lệch trạng thái thật (app bị tắt khi đang
    /// ghi → activity vẫn đếm giờ). Không còn chuyến → gỡ; gián đoạn → báo gián đoạn.
    func sync(state: TripState?, distanceKm: Double) {
        switch state {
        case nil: endAll()
        case .interrupted: markInterrupted(distanceKm: distanceKm)
        case .recording: break
        }
    }

    @available(iOS 16.2, *)
    @discardableResult
    private func push(_ state: TripActivityAttributes.ContentState) -> DispatchSemaphore {
        let done = DispatchSemaphore(value: 0)
        let activities = Activity<TripActivityAttributes>.activities
        // Task.detached: không cần main actor → không kẹt khi main đang chờ semaphore.
        Task.detached {
            for activity in activities {
                await activity.update(ActivityContent(state: state, staleDate: nil))
            }
            done.signal()
        }
        return done
    }
}
