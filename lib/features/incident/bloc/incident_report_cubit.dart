import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/incident/bloc/incident_report_state.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/media/media_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/incident/bloc/incident_report_state.dart';

/// Màn 12 · Ghi nhận sự cố: thông tin sự cố + danh sách file (tự cập nhật
/// tiến độ tải qua `watch`). Việc tải chạy ở `SyncRepository`, không ở đây –
/// rời màn không dừng tải.
///
/// Cubit: ghi chú lưu khi ô nhập mất focus / rời màn (không lưu theo từng phím
/// → không cần debounce, mỗi lần lưu là một lần gửi server).
@injectable
class IncidentReportCubit extends Cubit<IncidentReportState> {
  IncidentReportCubit(this._evidence, this._picker)
    : super(const IncidentReportState());

  final EvidenceRepository _evidence;
  final MediaPicker _picker;
  StreamSubscription<Incident?>? _incidentSub;
  StreamSubscription<List<Evidence>>? _evidenceSub;

  /// Chữ ghi chú đang gõ, chưa lưu (`null` = không có gì cần lưu, xem [saveNote]).
  String? draftNote;

  /// Mở sự cố có sẵn.
  void open(String incidentId) {
    emit(state.copyWith(incidentId: incidentId));
    _incidentSub = _evidence
        .watchIncident(incidentId)
        .listen((i) => emit(state.copyWith(incident: i)));
    _evidenceSub = _evidence
        .watchEvidence(incidentId)
        .listen((list) => emit(state.copyWith(evidence: list)));
  }

  /// Tạo sự cố mới (gắn chuyến + vị trí nếu có) rồi mở.
  Future<void> create({
    IncidentType type = IncidentType.other,
    String? tripId,
    double? lat,
    double? lng,
  }) async {
    final created = await _evidence.createIncident(
      type: type,
      tripId: tripId,
      lat: lat,
      lng: lng,
    );
    if (isClosed) return;
    switch (created) {
      case Ok(value: final id):
        open(id);
      case Err(:final failure):
        emit(state.copyWith(openFailure: failure));
    }
  }

  /// Ô ghi chú mất focus / rời màn → lưu (nếu có đổi).
  Future<Result<Unit>> saveNote() async {
    final id = state.incidentId;
    final note = draftNote;
    if (id == null || note == null) return const Ok(unit);
    draftNote = null;
    return await _evidence.updateNote(id, note.trim());
  }

  /// Chụp ảnh / quay video → copy vào app. `Ok(null)` = người dùng huỷ.
  Future<Result<Evidence?>> capture(EvidenceKind kind) async {
    final id = state.incidentId;
    if (id == null || state.capturing) return const Ok(null);
    emit(state.copyWith(capturing: true));
    try {
      final picked = await switch (kind) {
        EvidenceKind.photo => _picker.takePhoto(),
        EvidenceKind.video => _picker.recordVideo(),
      };
      switch (picked) {
        case Err(:final failure):
          return Err(failure);
        case Ok(value: null):
          return const Ok(null);
        case Ok(value: final String path):
          return await _evidence.addFile(
            incidentId: id,
            sourcePath: path,
            kind: kind,
          );
      }
    } finally {
      if (!isClosed) emit(state.copyWith(capturing: false));
    }
  }

  Future<Result<Unit>> restart(String evidenceId) =>
      _evidence.restart(evidenceId);

  Future<Result<Unit>> delete(String evidenceId) =>
      _evidence.delete(evidenceId);

  @override
  Future<void> close() async {
    await saveNote();
    await _incidentSub?.cancel();
    await _evidenceSub?.cancel();
    return await super.close();
  }
}
