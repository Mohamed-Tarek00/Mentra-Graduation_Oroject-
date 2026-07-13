import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/app_network_image.dart';
import 'package:mentra/core/utils/font_styles.dart';

class HomeAppbar extends StatelessWidget {
  const HomeAppbar({
    super.key,
    required this.name,
    required this.adhdLevel,
    this.imageUrl,
  });

  final String name;
  final String adhdLevel;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppNetworkImage(
          imageUrl: '$kImageBaseUrl$imageUrl',
          width: 50.r,
          height: 50.r,
          borderRadius: 25.r,
        ),

        SizedBox(width: 8.w),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, $name',
              style: FontStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w600,
                color: const Color(0xff404043),
              ),
            ),
            Row(
              children: [
                Text(
                  'Your ADHD level : ',
                  style: FontStyles.textStyle12.copyWith(
                    color: const Color(0xff404043),
                  ),
                ),
                Text(
                  adhdLevel,
                  style: FontStyles.textStyle12.copyWith(
                    color: kPrimaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
