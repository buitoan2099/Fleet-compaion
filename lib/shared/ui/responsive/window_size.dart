import 'package:flutter/material.dart';

enum WindowSize { compact, medium, expanded }

abstract class Breakpoints {
  static const medium = 600;
  static const expanded = 840;

  static WindowSize of(double width) => width >= expanded
      ? WindowSize.expanded
      : width >= medium
      ? WindowSize.medium
      : WindowSize.compact;
}

extension WindowSizeX on BuildContext {
  WindowSize get windowSize => Breakpoints.of(MediaQuery.of(this).size.width);

  bool get isCompact => windowSize == WindowSize.compact;
}
