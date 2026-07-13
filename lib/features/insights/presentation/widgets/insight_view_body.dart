import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/features/insights/presentation/widgets/focus_insight_card.dart';
import 'package:mentra/features/insights/presentation/widgets/focus_trend_chart.dart';
import 'package:mentra/features/insights/presentation/widgets/insight_card.dart';
import 'package:mentra/features/insights/presentation/widgets/quiz_performance_card.dart';
import 'package:mentra/features/insights/presentation/widgets/quiz_performance_header.dart';
import 'package:mentra/features/insights/presentation/widgets/weekly_insight_chart.dart';

class InsightViewBody extends StatelessWidget {
  const InsightViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> insightData = [
      {
        'iconPath': 'assets/icons/flash.svg',
        'value': '390 min',
        'label': 'This Week',
        'backgroundColor': Color(0XFFEAF1FF),
      },
      {
        'iconPath': 'assets/icons/focus.svg',
        'value': '24%',
        'label': 'Focus',
        'backgroundColor': Color(0XFFD1FAE5),
      },
      {
        'iconPath': 'assets/icons/medal.svg',
        'value': '12',
        'label': 'Sessions',
        'backgroundColor': Color(0XFFEDE9FE),
      },
      {
        'iconPath': 'assets/icons/fire.svg',
        'value': '7 days',
        'label': 'Streak',
        'backgroundColor': Color(0xFFFEF3C7),
      },
    ];
    return Padding(
      padding: primaryScreensPadding,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your Progress', style: FontStyles.textStyle20),

            SizedBox(height: 16.h),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: insightData.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 16,
              ),
              itemBuilder: (context, index) {
                final item = insightData[index];
                return InsightCard(
                  iconPath: item['iconPath'],
                  value: item['value'],
                  label: item['label'],
                  iconBackgroundColor: item['backgroundColor'],
                );
              },
            ),
            SizedBox(height: 24.h),
            Text('Most Productivity Days', style: FontStyles.textStyle20),
            SizedBox(height: 16.h),
            WeeklyInsightChart(),
            SizedBox(height: 16.h),
            const FocusInsightCard(),
            SizedBox(height: 24.h),
            Text('Focus Performance', style: FontStyles.textStyle20),
            SizedBox(height: 4.h),
            Text(
              'Daily focus time across the week',
              style: FontStyles.textStyle12.copyWith(color: Color(0xff404043)),
            ),
            SizedBox(height: 16.h),
            const FocusTrendChartCard(),
            SizedBox(height: 24.h),
            const QuizPerformanceHeader(),
            SizedBox(height: 16.h),
            const QuizPerformanceCard(),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
