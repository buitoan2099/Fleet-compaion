import 'dart:async';

import 'package:fleet_companion/shared/bloc/event_transformers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

/// Bloc thử: event `n` chờ 20 ms rồi emit `n`.
///
/// Lần chạy bị huỷ (restartable) vẫn chạy tiếp tới hết – `Future` không huỷ
/// được – nhưng Bloc bỏ các lần emit của nó → kiểm [emitted], không kiểm
/// "chạy xong".
class _Probe extends Bloc<int, int> {
  _Probe(EventTransformer<int> transformer) : super(0) {
    on<int>((n, emit) async {
      started.add(n);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      emit(n);
    }, transformer: transformer);
    _sub = stream.listen(emitted.add);
  }

  final started = <int>[];
  final emitted = <int>[];
  late final StreamSubscription<int> _sub;

  @override
  Future<void> close() async {
    await _sub.cancel();
    return await super.close();
  }
}

/// Gửi 1, 2, 3 cách nhau [gap], chờ mọi việc xong.
Future<_Probe> _run(
  EventTransformer<int> transformer, {
  Duration gap = Duration.zero,
}) async {
  final bloc = _Probe(transformer);
  for (final n in [1, 2, 3]) {
    bloc.add(n);
    await Future<void>.delayed(gap);
  }
  await Future<void>.delayed(const Duration(milliseconds: 400));
  await bloc.close();
  return bloc;
}

void main() {
  test('sequential: chạy lần lượt, emit cả 3 theo thứ tự', () async {
    final b = await _run(sequential());
    expect(b.emitted, [1, 2, 3]);
  });

  test('restartable: event mới huỷ lần cũ → chỉ emit lần cuối', () async {
    final b = await _run(restartable());
    expect(b.started, [1, 2, 3]);
    expect(b.emitted, [3]);
  });

  test('droppable: đang bận → bỏ event tới, chỉ chạy lần đầu', () async {
    final b = await _run(droppable());
    expect(b.started, [1]);
    expect(b.emitted, [1]);
  });

  test('droppable: xong việc rồi thì nhận event mới', () async {
    final b = await _run(droppable(), gap: const Duration(milliseconds: 40));
    expect(b.emitted, [1, 2, 3]);
  });

  test('debounceRestartable: gửi liên tục → chỉ chạy giá trị cuối', () async {
    final b = await _run(
      debounceRestartable(const Duration(milliseconds: 100)),
      gap: const Duration(milliseconds: 30),
    );
    expect(b.started, [3]);
    expect(b.emitted, [3]);
  });

  test(
    'debounceRestartable: ngừng đủ lâu giữa các lần → chạy từng lần',
    () async {
      final b = await _run(
        debounceRestartable(const Duration(milliseconds: 50)),
        gap: const Duration(milliseconds: 120),
      );
      expect(b.emitted, [1, 2, 3]);
    },
  );

  test('throttle: chạy lần đầu + lần cuối trong cửa sổ', () async {
    final b = await _run(throttle(const Duration(milliseconds: 100)));
    expect(b.started, [1, 3]);
  });
}
