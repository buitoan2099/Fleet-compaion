import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/responsive/readable_inset.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('màn hẹp → lề tối thiểu', () {
    expect(readableInset(390, 480), AppSpacing.screenH);
  });

  test('màn rộng → nội dung đúng chiều rộng tối đa, căn giữa', () {
    expect(readableInset(1000, 480), 260);
    expect(1000 - 2 * readableInset(1000, 480), 480);
  });

  test('vừa quá chiều rộng tối đa một chút → vẫn giữ lề tối thiểu', () {
    expect(readableInset(500, 480), AppSpacing.screenH);
  });
}
