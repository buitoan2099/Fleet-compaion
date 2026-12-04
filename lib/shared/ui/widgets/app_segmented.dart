import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:flutter/material.dart';

/// Thanh chọn 2–4 mục (Simulator / Bluetooth). Tự viết để giống mockup
/// (SegmentedButton của Material khác hình). Nền mục đang chọn đổi màu 200 ms.
/// Spec muốn nền trượt sang mục mới – chưa làm (cần AnimatedAlign + LayoutBuilder).
class AppSegmented extends StatelessWidget {
  const AppSegmented({
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
    super.key,
  });

  final List<String> items;
  final int selectedIndex;

  /// `null` → khoá (vd đang kết nối).
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textTheme;
    final onChanged = this.onChanged;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outline),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          children: [
            for (final (i, label) in items.indexed)
              Expanded(
                child: Semantics(
                  button: true,
                  selected: i == selectedIndex,
                  inMutuallyExclusiveGroup: true,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onChanged == null ? null : () => onChanged(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: i == selectedIndex ? colors.surfaceHigh : null,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        label,
                        style: text.labelMedium?.copyWith(
                          color: i == selectedIndex
                              ? colors.text
                              : colors.textMuted,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
