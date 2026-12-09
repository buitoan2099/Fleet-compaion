import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_state.freezed.dart';

/// freezed: có `List` điểm cần so sánh theo nội dung + cập nhật từng phần.
@freezed
abstract class TripScreenState with _$TripScreenState {
  const factory TripScreenState({
    /// `null` = không có chuyến.
    TripStatus? status,
    @Default(<TrackPoint>[]) List<TrackPoint> points,
    @Default(TrackMetrics()) TrackMetrics metrics,

    /// Đọc journal lỗi (lần điểm sau tự thử lại).
    Failure? trackFailure,
  }) = _TripScreenState;
}
