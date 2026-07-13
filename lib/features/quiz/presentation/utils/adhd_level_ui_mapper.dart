import 'package:flutter/material.dart';
import 'package:mentra/features/quiz/domain/entity/adhd_level.dart';
import 'package:mentra/features/quiz/presentation/utils/adhd_level_config.dart';

AdhdLevelConfig getLevelConfig(AdhdLevel level) {
  switch (level) {
    case AdhdLevel.mild:
      return AdhdLevelConfig(
        color: const Color(0xff0EC475),
        backgroundColor: Color(0xff0EC475).withOpacity(.1),
        title: 'Mild ADHD',
        textColor: Color(0xff054529),
      );

    case AdhdLevel.moderate:
      return AdhdLevelConfig(
        color: const Color(0xffF4BF64),
        backgroundColor: Color(0xffF4BF64).withOpacity(.1),
        title: 'Moderate ADHD',
        textColor: Color(0xff593900),
      );

    case AdhdLevel.severe:
      return AdhdLevelConfig(
        color: const Color(0xffFFA0A0),
        backgroundColor: Color(0xffFFA0A0).withOpacity(.1),
        title: 'Severe ADHD',
        textColor: Color(0xff6E1616),
      );

    default:
      return AdhdLevelConfig(
        color: Colors.grey,
        backgroundColor: Colors.grey.withOpacity(.1),
        title: "No recommendation available.",
        textColor: Colors.black,
      );
  }
}
