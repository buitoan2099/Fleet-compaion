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
  // sizeOf: chỉ rebuild khi kích thước đổi (không theo bàn phím, cỡ chữ, padding…).
  WindowSize get windowSize => Breakpoints.of(MediaQuery.sizeOf(this).width);

  bool get isCompact => windowSize == WindowSize.compact;
}
