import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AboutHeaderSection extends StatelessWidget {
  const AboutHeaderSection({super.key});
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset('assets/banners/about_mentra_header.svg');
  }
}
