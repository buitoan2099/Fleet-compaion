import 'dart:async';

import 'package:fleet_companion/shared/loading/bloc/loading_cubit.dart';
import 'package:fleet_companion/shared/loading/loading_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late LoadingCubit cubit;
  late LoadingController controller;

  setUp(() {
    cubit = LoadingCubit();
    controller = LoadingController(cubit);
  });

  tearDown(() => cubit.close());

  test('run: bật trong lúc chạy, tắt khi xong, trả kết quả', () async {
    final done = Completer<int>();
    final future = controller.run(() => done.future);
    expect(cubit.state, isTrue);

    done.complete(42);
    expect(await future, 42);
    expect(cubit.state, isFalse);
  });

  test('run: tác vụ lỗi → vẫn tắt, lỗi ném ra cho bên gọi', () async {
    final future = controller.run<void>(() async => throw StateError('x'));
    await expectLater(future, throwsStateError);
    expect(cubit.state, isFalse);
  });

  test('showLoading / hideLoading theo vé', () {
    final ticket = controller.showLoading();
    expect(cubit.state, isTrue);
    controller.hideLoading(ticket);
    expect(cubit.state, isFalse);
  });

  test('run không bị hideLoading của vé khác bên trong tắt nhầm', () async {
    final other = controller.showLoading();
    final done = Completer<void>();
    final future = controller.run(() => done.future);
    controller.hideLoading(other);
    expect(cubit.state, isTrue); // run vẫn giữ vé của nó

    done.complete();
    await future;
    expect(cubit.state, isFalse);
  });

  test('reset giữa chừng → tắt; run kết thúc muộn không ảnh hưởng', () async {
    final done = Completer<void>();
    final future = controller.run(() => done.future);
    controller.reset();
    expect(cubit.state, isFalse);

    final fresh = controller.showLoading();
    done.complete();
    await future;
    expect(cubit.state, isTrue); // loading mới không bị tắt bởi vé cũ
    controller.hideLoading(fresh);
  });
}
