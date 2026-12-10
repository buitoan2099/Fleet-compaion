import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:flutter/material.dart';

/// Chỉ số không khung: nhãn `bodySmall` muted + giá trị `titleLarge` + đơn vị.
class InlineStat extends StatelessWidget {
  const InlineStat({
    required this.label,
    required this.value,
    this.unit,
    super.key,
  });

  final String label;
  final String value;
  final String? unit;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          label,
          style: text.bodySmall?.copyWith(color: colors.textMuted),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text.rich(
          TextSpan(
            text: value,
            children: [
              if (unit case final unit?)
                TextSpan(
                  text: ' $unit',
                  style: text.bodySmall?.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: colors.textMuted,
                  ),
                ),
            ],
          ),
          style: text.titleLarge?.copyWith(color: colors.text),
          maxLines: 1,
        ),
      ],
    );
  }
}
