import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:flutter/material.dart';

/// Công tắc tự vẽ: rãnh 46 × 28 bo tròn, nút tròn 22.
/// Bật: rãnh `primary`, nút `onPrimary`. Tắt: rãnh `outline`, nút `surface`.
/// `onChanged == null` → mờ 40% (quy ước disabled chung).
///
/// Không dùng `Switch` Material 3: kích thước cố định 52 × 32, không đổi được
/// qua theme.
class AppSwitch extends StatelessWidget {
  const AppSwitch({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool>? onChanged;

  static const _width = 46.0;
  static const _height = 28.0;
  static const _thumb = 22.0;
  static const _duration = Duration(milliseconds: 150);

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final enabled = onChanged != null;
    return Semantics(
      toggled: value,
      enabled: enabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? () => onChanged!(!value) : null,
        // Vùng chạm tối thiểu 44 (chuẩn tiếp cận), rãnh vẫn 46 × 28.
        child: SizedBox(
          height: 44,
          child: Center(
            child: Opacity(
              opacity: enabled ? 1 : 0.4,
              child: AnimatedContainer(
                duration: _duration,
                width: _width,
                height: _height,
                padding: const EdgeInsets.all((_height - _thumb) / 2),
                decoration: BoxDecoration(
                  color: value ? colors.primary : colors.outline,
                  borderRadius: BorderRadius.circular(_height / 2),
                ),
                child: AnimatedAlign(
                  duration: _duration,
                  curve: Curves.easeOut,
                  alignment: value
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: _thumb,
                    height: _thumb,
                    decoration: BoxDecoration(
                      color: value ? colors.onPrimary : colors.surface,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: colors.text.withValues(alpha: 0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
