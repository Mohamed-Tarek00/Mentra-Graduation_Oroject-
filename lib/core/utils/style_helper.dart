import 'package:flutter/material.dart';

class AdhdLevelStyle {
  final Color backgroundColor;
  final Color borderColor;
  final Color badgeColor;
  final Color textColor;

  const AdhdLevelStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.badgeColor,
    required this.textColor,
  });
}

class AdhdLevelStyles {
  static AdhdLevelStyle fromLevel(String? level) {
    switch (level?.toLowerCase()) {
      case 'mild adhd':
        return const AdhdLevelStyle(
          backgroundColor: Color(0xFFF2FFF9),
          borderColor: Color(0xFF0EC475),
          badgeColor: Color(0xFF0EC475),
          textColor: Color(0xFF054529),
        );

      case 'moderate adhd':
        return const AdhdLevelStyle(
          backgroundColor: Color(0xFFFFF6E6),
          borderColor: Color(0xFFFFE2B0),
          badgeColor: Color(0xFFF4BF64),
          textColor: Color(0xFF593900),
        );

      case 'severe adhd':
        return const AdhdLevelStyle(
          backgroundColor: Color(0xFFF8E9E9),
          borderColor: Color(0xFFE9BBBB),
          badgeColor: Color(0xFFFFA0A0),
          textColor: Color(0xFF6E1616),
        );

      default:
        return const AdhdLevelStyle(
          backgroundColor: Color(0xFFF5F5F5),
          borderColor: Color(0xFFBDBDBD),
          badgeColor: Color(0xFF9E9E9E),
          textColor: Color(0xFF424242),
        );
    }
  }
}
