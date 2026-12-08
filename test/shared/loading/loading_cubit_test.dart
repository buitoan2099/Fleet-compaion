import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/shared/loading/bloc/loading_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  LoadingCubit build() => LoadingCubit();

  blocTest<LoadingCubit, bool>(
    'show → true, hide đúng vé → false',
    build: build,
    act: (c) => c.hide(c.show()),
    expect: () => [true, false],
  );

  blocTest<LoadingCubit, bool>(
    'hai tác vụ → chỉ false khi cả hai đóng',
    build: build,
    act: (c) {
      final a = c.show();
      final b = c.show();
      c.hide(a);
      expect(c.state, isTrue);
      c.hide(b);
    },
    expect: () => [true, false],
  );

  blocTest<LoadingCubit, bool>(
    'hide cùng vé hai lần → lần sau bỏ qua, không tắt nhầm tác vụ khác',
    build: build,
    act: (c) {
      final a = c.show();
      c
        ..show() // tác vụ B vẫn chạy
        ..hide(a)
        ..hide(a);
    },
    expect: () => [true],
  );

  blocTest<LoadingCubit, bool>(
    'reset → false; vé cũ hide muộn không tắt loading của phiên mới',
    build: build,
    act: (c) {
      final old = c.show();
      c
        ..reset()
        ..show() // phiên mới
        ..hide(old);
    },
    expect: () => [true, false, true],
  );

  blocTest<LoadingCubit, bool>(
    'reset khi không có vé → không emit',
    build: build,
    act: (c) => c.reset(),
    expect: () => <bool>[],
  );
}
