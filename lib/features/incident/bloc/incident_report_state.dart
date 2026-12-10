import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'incident_report_state.freezed.dart';

/// freezed: có `List` file cần so sánh theo nội dung + cập nhật từng phần.
@freezed
abstract class IncidentReportState with _$IncidentReportState {
  const factory IncidentReportState({
    /// `null` = đang tạo sự cố mới.
    String? incidentId,
    Incident? incident,
    @Default(<Evidence>[]) List<Evidence> evidence,

    /// Đang mở camera / copy file → khoá 2 nút chụp.
    @Default(false) bool capturing,

    /// Lỗi tạo sự cố (không mở được màn).
    Failure? openFailure,
  }) = _IncidentReportState;

  const IncidentReportState._();

  int get verifiedCount =>
      evidence.where((e) => e.state == EvidenceState.verified).length;
}
