import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'session_chip.dart';
import '../cubits/study_session_cubit/study_session_cubit.dart';

class SessionTabs extends StatelessWidget {
  const SessionTabs({super.key, required this.onTabChanged});

  final Function(int) onTabChanged;

  final List<Map<String, String>> studySections = const [
    {'title': 'Summary', 'icon': 'assets/icons/notes.svg'},
    {'title': 'Highlights', 'icon': 'assets/icons/highlight.svg'},
    {'title': 'Quiz', 'icon': 'assets/icons/quiz.svg'},
  ];

  @override
  Widget build(BuildContext context) {
    final currentIndex = context.watch<StudySessionCubit>().state.currentIndex;

    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: const Color(0xffF1F2F6),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(studySections.length, (index) {
          final item = studySections[index];

          return SessionChip(
            title: item['title']!,
            iconPath: item['icon']!,
            isSelected: currentIndex == index,
            onTap: () => onTabChanged(index),
          );
        }),
      ),
    );
  }
}
