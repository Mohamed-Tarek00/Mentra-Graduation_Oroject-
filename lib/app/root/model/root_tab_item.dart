import 'package:flutter/widgets.dart';

class RootTabItem {
  const RootTabItem({
    required this.label,
    required this.iconPath,
    required this.activeIconPath,
    required this.page,
  });

  final String label;
  final String iconPath;
  final String activeIconPath;
  final Widget page;
}
