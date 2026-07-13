import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'smooth_charter_printer.dart';

class FocusTrendChartCard extends StatefulWidget {
  const FocusTrendChartCard({super.key});

  @override
  State<FocusTrendChartCard> createState() => _FocusTrendChartCardState();
}

class _FocusTrendChartCardState extends State<FocusTrendChartCard>
    with SingleTickerProviderStateMixin {
  final List<double> values = [20, 40, 35, 38, 33, 50, 45, 75, 20];

  late AnimationController _controller;

  final List<int> yLabels = [0, 20, 40, 60, 80];

  final List<String> xLabels = [
    "Mon",
    "Tue",
    "Wed",
    "Thu",
    "Fri",
    "Sat",
    "Sun",
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20),
        ],
      ),
      child: SizedBox(
        height: 260.h,
        child: Column(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Y AXIS
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: yLabels.reversed
                        .map(
                          (e) => Text("${e}m", style: FontStyles.textStyle12),
                        )
                        .toList(),
                  ),

                  SizedBox(width: 4.w),

                  // CHART
                  Expanded(
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return CustomPaint(
                          painter: SmoothChartPainter(
                            values: values,
                            progress: _controller.value,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 8.h),

            // X AXIS
            LayoutBuilder(
              builder: (context, constraints) {
                final step = constraints.maxWidth / (xLabels.length - 1);

                return Padding(
                  padding: EdgeInsets.only(left: step),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: xLabels
                        .map((e) => Text(e, style: FontStyles.textStyle12))
                        .toList(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
