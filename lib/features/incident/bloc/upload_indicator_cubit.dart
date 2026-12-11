import 'dart:async';

import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Trạng thái nút tròn nổi. `sealed` viết tay: 3 trường hợp, ít field, không
/// cần `copyWith`.
sealed class UploadIndicatorState {
  const UploadIndicatorState();
}

/// Không có gì đang tải / lỗi, hoặc người dùng đã chọn ẩn nút "xong".
final class UploadIndicatorHidden extends UploadIndicatorState {
  const UploadIndicatorHidden();
}

/// Còn file đang tải hoặc file lỗi.
final class UploadIndicatorActive extends UploadIndicatorState {
  const UploadIndicatorActive(
    this.summary, {
    required this.incidents,
    required this.progress,
  });

  /// Số file đang tải / lỗi cho nút tròn.
  final UploadSummary summary;

  /// % của **cả đợt** (0–1): sự cố đã xong tính đủ → không tụt khi một sự cố
  /// xong trước.
  final double progress;

  /// Danh sách cho sheet: **cả đợt** – sự cố đã tải xong vẫn giữ chỗ
  /// (`activeCount` = `errorCount` = 0), không biến mất rồi hiện lại lúc xong
  /// hết. Sự cố gần nhất trước.
  final List<IncidentUpload> incidents;
}

/// Vừa tải xong hết – giữ nút (dấu tích) tới khi người dùng chọn ẩn.
/// [incidents]: các sự cố đã tải trong đợt, sự cố gần nhất trước.
final class UploadIndicatorDone extends UploadIndicatorState {
  const UploadIndicatorDone(this.incidents);

  final List<IncidentUpload> incidents;
}

/// Nút tròn nổi: tổng file bằng chứng chưa xong / lỗi trên mọi tab.
///
/// "Xong" chỉ khi trước đó **có file đang tải** rồi hết: chỉ còn file lỗi mà
/// người dùng xoá đi thì ẩn luôn, không báo "đã tải xong".
@injectable
class UploadIndicatorCubit extends Cubit<UploadIndicatorState> {
  UploadIndicatorCubit(EvidenceRepository evidence)
    : super(const UploadIndicatorHidden()) {
    _sub = evidence.watchSummary().listen(_onSummary);
  }

  late final StreamSubscription<UploadSummary> _sub;

  /// Sự cố đã có file tải trong đợt này (từ lúc nút hiện) – để màn "xong"
  /// liệt kê. Thứ tự gặp lần đầu (đọc ngược → sự cố mới nhất trước).
  final _uploaded = <String, IncidentUpload>{};

  void _onSummary(UploadSummary summary) {
    if (summary.isVisible) {
      for (final i in summary.incidents.reversed) {
        if (i.activeCount == 0) continue;
        // Đã có → cập nhật tại chỗ, không đổi thứ tự.
        _uploaded[i.incidentId] = i;
      }
      final current = {for (final i in summary.incidents) i.incidentId: i};
      final incidents = [
        for (final MapEntry(:key, :value)
            in _uploaded.entries.toList().reversed)
          current[key] ?? _finished(value),
        // Chỉ có file lỗi, chưa tải gì trong đợt → không nằm trong _uploaded.
        for (final i in summary.incidents)
          if (!_uploaded.containsKey(i.incidentId)) i,
      ];
      final total = incidents.fold(0, (s, i) => s + i.totalBytes);
      final uploaded = incidents.fold(0, (s, i) => s + i.uploadedBytes);
      emit(
        UploadIndicatorActive(
          summary,
          incidents: incidents,
          progress: total == 0 ? summary.progress : uploaded / total,
        ),
      );
      return;
    }
    if (state is UploadIndicatorDone) return; // chờ người dùng chọn ẩn
    if (_uploaded.isNotEmpty) {
      emit(UploadIndicatorDone(_uploaded.values.toList().reversed.toList()));
    } else if (state is UploadIndicatorActive) {
      emit(const UploadIndicatorHidden());
    }
  }

  static IncidentUpload _finished(IncidentUpload i) =>
      i.copyWith(activeCount: 0, errorCount: 0, uploadedBytes: i.totalBytes);

  /// Người dùng bấm "Ẩn" ở danh sách "xong" → ẩn, bắt đầu đợt mới.
  void hide() {
    if (state is! UploadIndicatorDone) return;
    _uploaded.clear();
    emit(const UploadIndicatorHidden());
  }

  @override
  Future<void> close() async {
    await _sub.cancel();
    return await super.close();
  }
}
