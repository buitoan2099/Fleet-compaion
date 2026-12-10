import 'dart:async';

import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Nút tròn nổi: tổng file bằng chứng chưa xong / lỗi trên mọi tab.
@injectable
class UploadIndicatorCubit extends Cubit<UploadSummary> {
  UploadIndicatorCubit(EvidenceRepository evidence)
    : super(const UploadSummary()) {
    _sub = evidence.watchSummary().listen(emit);
  }

  late final StreamSubscription<UploadSummary> _sub;

  @override
  Future<void> close() async {
    await _sub.cancel();
    return await super.close();
  }
}
