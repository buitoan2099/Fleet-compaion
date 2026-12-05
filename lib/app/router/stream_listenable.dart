import 'dart:async';

import 'package:flutter/foundation.dart';

/// Đổi Stream thành Listenable cho `GoRouter.refreshListenable`: mỗi giá trị
/// mới → router chạy lại `redirect`.
class StreamListenable extends ChangeNotifier {
  StreamListenable(Stream<Object?> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<Object?> _sub;

  @override
  void dispose() {
    unawaited(_sub.cancel());
    super.dispose();
  }
}
