import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/font_styles.dart';
import 'package:mentra/core/widgets/circular_next_button.dart';


class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      'image': 'assets/banners/banner1.svg',
      'title': 'Study smarter, not harder',
      'subtitle':
          'Break your study sessions into small,\nfocused steps designed for the ADHD\nmind',
    },
    {
      'image': 'assets/banners/banner2.svg',
      'title': 'Stay Focused & Organized',
      'subtitle':
          'Plan your tasks clearly and track your\n progress without feeling overwhelmed.',
    },
    {
      'image': 'assets/banners/banner3.svg',
      'title': 'Achieve Your Study Goals',
      'subtitle':
          'Build consistent habits and celebrate\n small wins every day',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  double get _progress => (_currentPage + 1) / _pages.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: Padding(
        padding: primaryScreensPadding,
        child: Column(
          children: [
            Expanded(
              flex: 15,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        page['image']!,
                        width: 325.w,
                        height: 250.h,
                      ),

                      SizedBox(height: 40.h),

                      Text(
                        page['title']!,
                        style: FontStyles.textStyle24,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                      ),

                      SizedBox(height: 16.h),

                      Text(
                        page['subtitle']!,
                        maxLines: 3,
                        textAlign: TextAlign.center,
                        style: FontStyles.subText,
                      ),
                    ],
                  );
                },
              ),
            ),

            const Spacer(),

            CircularNextButton(
              progress: _progress,
              onPressed: () {
                if (_currentPage < _pages.length - 1) {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  context.go(AppRouterNames.authView);
                }
              },
            ),

            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
