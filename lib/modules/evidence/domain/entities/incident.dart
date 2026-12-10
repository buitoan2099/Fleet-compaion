import 'package:freezed_annotation/freezed_annotation.dart';

part 'incident.freezed.dart';

/// Loại sự cố – tên enum là giá trị gửi server (`type`).
enum IncidentType { harshBraking, dtc, geofence, other }

/// Sự cố do tài xế ghi nhận; bằng chứng (`Evidence`) gắn theo `id`.
@freezed
abstract class Incident with _$Incident {
  const factory Incident({
    required String id,
    required IncidentType type,
    required DateTime occurredAt,
    @Default('') String note,
    String? tripId,
    double? lat,
    double? lng,
  }) = _Incident;
}
