import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Ô nhập: cao 56, bo 16, nền `surface`, viền `outline` →
/// focus `primary` → lỗi `error` + dòng lỗi bên dưới. Icon đầu 20 `textMuted`.
/// [label] (nếu có): tiêu đề phía trên ô, cách 8.
/// Chạm ra ngoài ô → tắt bàn phím.
///
/// [obscure] = ô mật khẩu: tự có nút hiện / ẩn ([toggleLabels] là nhãn a11y).
class AppTextField extends StatefulWidget {
  const AppTextField({
    required this.hint,
    this.label,
    this.icon,
    this.initialValue,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.enabled = true,
    this.obscure = false,
    this.toggleLabels,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
    super.key,
  });

  final String hint;

  /// Tiêu đề phía trên ô (vd "Số điện thoại"). Đọc cùng ô cho trình đọc màn hình.
  final String? label;

  /// Đường dẫn trong `AppIcons`.
  final String? icon;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? errorText;
  final bool enabled;
  final bool obscure;

  /// (nhãn "Hiện", nhãn "Ẩn") cho nút mắt khi [obscure].
  final (String show, String hide)? toggleLabels;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textTheme;

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: color, width: width),
        );

    final labels = widget.toggleLabels;
    final field = TextFormField(
      initialValue: widget.initialValue,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      // Mặc định trên điện thoại chạm ra ngoài không bỏ focus → bàn phím vẫn mở.
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      enabled: widget.enabled,
      obscureText: _hidden,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      autofillHints: widget.autofillHints,
      inputFormatters: widget.inputFormatters,
      style: text.bodyLarge?.copyWith(color: colors.text),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: text.bodyLarge?.copyWith(color: colors.textMuted),
        errorText: widget.errorText,
        errorStyle: text.bodySmall?.copyWith(color: colors.error),
        filled: true,
        fillColor: colors.surface,
        constraints: const BoxConstraints(minHeight: 56),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: 18,
        ),
        prefixIcon: widget.icon == null
            ? null
            : Padding(
                padding: const EdgeInsets.only(left: AppSpacing.lg, right: 10),
                child: AppIcon(widget.icon!, size: 20, color: colors.textMuted),
              ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: widget.obscure
            ? IconButton(
                tooltip: labels == null
                    ? null
                    : (_hidden ? labels.$1 : labels.$2),
                onPressed: () => setState(() => _hidden = !_hidden),
                icon: AppIcon(
                  _hidden ? AppIcons.eye : AppIcons.eyeOff,
                  size: 20,
                  color: colors.textMuted,
                ),
              )
            : null,
        border: border(colors.outline),
        enabledBorder: border(colors.outline),
        disabledBorder: border(colors.outline),
        focusedBorder: border(colors.primary, 1.5),
        errorBorder: border(colors.error),
        focusedErrorBorder: border(colors.error, 1.5),
      ),
    );

    final label = widget.label;
    if (label == null) return field;
    // MergeSemantics: trình đọc màn hình đọc "Số điện thoại, ô nhập" một lần.
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          Text(label, style: text.titleMedium?.copyWith(color: colors.text)),
          field,
        ],
      ),
    );
  }
}
