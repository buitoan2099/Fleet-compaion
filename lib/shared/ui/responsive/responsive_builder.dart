import 'package:fleet_companion/shared/ui/responsive/window_size.dart';
import 'package:flutter/material.dart';

class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    required this.compact,
    this.medium,
    this.expanded,
    super.key,
  });

  final WidgetBuilder compact;
  final WidgetBuilder? medium;
  final WidgetBuilder? expanded;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return switch (Breakpoints.of(constraints.maxWidth)) {
          WindowSize.compact => compact(context),
          WindowSize.medium => (medium ?? compact)(context),
          WindowSize.expanded => (expanded ?? medium ?? compact)(context),
        };
      },
    );
  }
}
