import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/custom_button.dart';
import 'package:mentra/features/insights/presentation/widgets/insight_bar.dart';

class WeeklyInsightChart extends StatelessWidget {
   WeeklyInsightChart({super.key});

  final List<Map<String, dynamic>> data = [
    {'day': 'SUN', 'value': 20},
    {'day': 'Mon', 'value': 55},
    {'day': 'Tue', 'value': 60},
    {'day': 'Wed', 'value': 80, 'isSelected': true},
    {'day': 'Thu', 'value': 70},
    {'day': 'Fri', 'value': 45},
    {'day': 'Sat', 'value': 35},
  ];

  @override
  Widget build(BuildContext context) {
    // final maxValue = data
    //     .map((e) => e['value'] as int)
    //     .reduce((a, b) => a > b ? a : b);

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xffFDFDFD),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.15),
            blurRadius: 20,
            spreadRadius: -5,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: .end,
            children: data.map((e) {
              return InsightBar(
                value: e['value'] as int,
                label: e['day'] as String,
                isSelected: e['isSelected'] ?? false,
              );
            }).toList(),
          ),

          SizedBox(height: 16.h),

          CustomButton(
            title: '',
            width: 170.w,
            height: 40.h,
            child: Text(
              'Best day: Wednesday',
              style: FontStyles.textStyle12.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
