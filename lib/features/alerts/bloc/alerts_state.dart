import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/alert/alert.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'alerts_state.freezed.dart';

/// freezed: list so sánh theo nội dung + `copyWith` đặt `filter` / `failure`
/// về `null`.
@freezed
abstract class AlertsState with _$AlertsState {
  const factory AlertsState({
    /// Mới nhất trước.
    @Default([]) List<Alert> alerts,

    /// Chưa đọc xong lần đầu → skeleton.
    @Default(true) bool loading,

    /// `null` = tất cả.
    AlertCategory? filter,
    Failure? failure,
  }) = _AlertsState;

  const AlertsState._();

  List<Alert> get visible => filter == null
      ? alerts
      : [
          for (final a in alerts)
            if (a.type.category == filter) a,
        ];

  bool get hasUnread => alerts.any((a) => !a.read);
}
