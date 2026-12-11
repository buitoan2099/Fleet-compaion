import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/widgets/app_card.dart';
import 'package:flutter/material.dart';

/// StatCard thu gọn (chi tiết chuyến, chi tiết cảnh báo): nhãn · giá trị 17/700 · đơn vị dòng dưới.
class DetailStat extends StatelessWidget {
  const DetailStat({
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
    final muted = text.bodySmall?.copyWith(color: colors.textMuted);
    return AppCard(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2,
        children: [
          Text(
            label,
            style: muted,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            value,
            maxLines: 1,
            style: text.titleMedium?.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: colors.text,
            ),
          ),
          Text(unit ?? '', style: muted, maxLines: 1),
        ],
      ),
    );
  }
}
