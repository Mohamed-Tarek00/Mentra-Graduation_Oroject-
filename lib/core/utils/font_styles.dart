import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mentra/core/constant.dart';

abstract class FontStyles {
  static final TextStyle subText = GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: Color(0xff8E8E93),
  );

  static final TextStyle textStyle32 = GoogleFonts.poppins(
    fontWeight: FontWeight.w500,
    fontSize: 32.sp,
    color: Colors.white,
  );
  static final TextStyle textStyle24 = GoogleFonts.poppins(
    fontWeight: FontWeight.w600,
    fontSize: 24.sp,
    color: textColor,
  );
  static final TextStyle textStyle22 = GoogleFonts.poppins(
    fontSize: 22.sp,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );
  static final TextStyle textStyle20 = GoogleFonts.poppins(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: textColor,
  );
  static final TextStyle textStyle18 = GoogleFonts.poppins(
    fontSize: 18.sp,
    color: Colors.white,
    fontWeight: FontWeight.w300,
  );
  static final TextStyle textStyle14 = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w300,
    color: Color(0xff404043),
  );

  static final TextStyle textStyle15 = GoogleFonts.poppins(
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    color: Color(0xff404043),
  );
  static final TextStyle textStyle16 = GoogleFonts.poppins(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: Color(0xff404043),
  );
  static final TextStyle textStyle13 = GoogleFonts.poppins(
    fontSize: 13.sp,
    fontWeight: FontWeight.w300,
    color: textColor,
  );
  static final TextStyle textStyle12 = GoogleFonts.poppins(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: Color(0xff8E8E93),
  );
  static final TextStyle textStyle11 = GoogleFonts.poppins(
    fontSize: 11.sp,
    fontWeight: FontWeight.w500,
    color: Color(0xff8E8E93),
  );
  static final TextStyle textStyle10 = GoogleFonts.poppins(
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
    color: Color(0xff5690D1),
  );
  static final TextStyle textStyle8 = GoogleFonts.poppins(
    fontSize: 8.sp,
    fontWeight: FontWeight.w300,
    color: Color(0xff404043),
  );
}
