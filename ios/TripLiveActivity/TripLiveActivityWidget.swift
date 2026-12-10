import ActivityKit
import SwiftUI
import WidgetKit

/// Giao diện Live Activity "Đang ghi chuyến đi": màn khoá + Dynamic Island.
///
/// Dữ liệu do plugin `vehicle_link` đẩy lên (TripLiveActivity.swift). Đồng hồ tự
/// chạy bằng `Text(timerInterval:)` – không cần app cập nhật mỗi giây.
/// Bấm bất kỳ đâu → mở app với URL `fleetcompanion://open-trip` → plugin báo Dart
/// mở màn đang ghi.
struct TripLiveActivityWidget: Widget {
    static let openURL = URL(string: "fleetcompanion://open-trip")!

    var body: some WidgetConfiguration {
        ActivityConfiguration(for: TripActivityAttributes.self) { context in
            LockScreenView(context: context)
                .padding(16)
                .widgetURL(Self.openURL)
        } dynamicIsland: { context in
            let state = context.state
            return DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Label {
                        ElapsedText(context: context)
                    } icon: {
                        CarIcon(interrupted: state.interrupted)
                    }
                    .font(.headline)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    DistanceText(km: state.distanceKm)
                        .font(.headline)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    HStack {
                        Text(state.interrupted ? context.attributes.interruptedTitle : context.attributes.title)
                            .font(.subheadline)
                            .foregroundStyle(state.interrupted ? .red : .secondary)
                        Spacer()
                        SpeedText(kmh: state.speedKmh)
                            .font(.subheadline)
                    }
                }
            } compactLeading: {
                CarIcon(interrupted: state.interrupted)
            } compactTrailing: {
                DistanceText(km: state.distanceKm)
                    .font(.caption2)
                    .monospacedDigit()
            } minimal: {
                CarIcon(interrupted: state.interrupted)
            }
            .widgetURL(Self.openURL)
        }
    }
}

private struct LockScreenView: View {
    let context: ActivityViewContext<TripActivityAttributes>

    var body: some View {
        let state = context.state
        HStack(spacing: 12) {
            CarIcon(interrupted: state.interrupted)
                .font(.title2)
                .frame(width: 44, height: 44)
                .background(Circle().fill(.tint.opacity(0.15)))
            VStack(alignment: .leading, spacing: 2) {
                Text(state.interrupted ? context.attributes.interruptedTitle : context.attributes.title)
                    .font(.headline)
                    .foregroundStyle(state.interrupted ? .red : .primary)
                if state.interrupted {
                    Text(context.attributes.interruptedText)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                } else {
                    ElapsedText(context: context)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer(minLength: 8)
            VStack(alignment: .trailing, spacing: 2) {
                DistanceText(km: state.distanceKm)
                    .font(.title3.weight(.semibold))
                SpeedText(kmh: state.speedKmh)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

/// Thời gian từ lúc bắt đầu; gián đoạn → không đếm nữa (chỉ hiện "–").
private struct ElapsedText: View {
    let context: ActivityViewContext<TripActivityAttributes>

    var body: some View {
        if context.state.interrupted {
            Text("–")
        } else {
            Text(timerInterval: context.attributes.startedAt...Date.distantFuture, countsDown: false)
                .monospacedDigit()
        }
    }
}

private struct DistanceText: View {
    let km: Double

    var body: some View {
        Text("\(km.formatted(.number.precision(.fractionLength(1)))) km")
            .monospacedDigit()
    }
}

private struct SpeedText: View {
    let kmh: Double?

    var body: some View {
        Text(kmh.map { "\(Int($0.rounded())) km/h" } ?? "– km/h")
            .monospacedDigit()
    }
}

private struct CarIcon: View {
    let interrupted: Bool

    var body: some View {
        Image(systemName: interrupted ? "exclamationmark.triangle.fill" : "car.fill")
            .foregroundStyle(interrupted ? .red : Color.accentColor)
    }
}
