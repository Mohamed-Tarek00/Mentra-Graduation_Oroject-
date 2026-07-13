import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/core/utils/font_styles.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    this.prefixIcon,
    this.controller,
    this.validator,
    this.isPassword = false,
    this.keyboardType,
    this.textInputAction,
    this.focusNode,
    this.onFieldSubmitted,
    this.readOnly = false,
    this.onTap,
    this.maxLines = 1,
  });

  final bool readOnly;
  final VoidCallback? onTap;
  final String label;
  final String hint;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final Function(String)? onFieldSubmitted;
  final int maxLines;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();

    _obscureText = widget.isPassword;

    _focusNode = widget.focusNode ?? FocusNode();

    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _togglePassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  bool get _hasError {
    if (widget.validator == null || widget.controller == null) return false;
    final text = widget.controller!.text;
    if (text.isEmpty) return false;
    return widget.validator!(text) != null;
  }

  Color get _currentColor {
    if (_hasError) return Colors.red;
    if (_isFocused) return Color(0xff404043);
    return const Color(0xff8E8E93);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: FontStyles.textStyle15.copyWith(color: Color(0xff404043)),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          focusNode: _focusNode,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          onFieldSubmitted: widget.onFieldSubmitted,
          readOnly: widget.readOnly,
          onTap: widget.onTap,
          obscureText: _obscureText,
          maxLines: widget.maxLines,
          decoration: InputDecoration(
            hint: Text(
              widget.hint,
              style: FontStyles.textStyle12.copyWith(color: _currentColor),
            ),
            prefixIcon: widget.prefixIcon != null
                ? IconTheme(
                    data: IconThemeData(color: _currentColor),
                    child: widget.prefixIcon!,
                  )
                : null,
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: _togglePassword,
                    icon: _obscureText
                        ? SvgPicture.asset(
                            "assets/icons/eye_closed.svg",
                            colorFilter: ColorFilter.mode(
                              _isFocused
                                  ? Color(0xff5690D1)
                                  : const Color(0xff8E8E93),
                              BlendMode.srcIn,
                            ),
                            width: 22.w,
                            height: 22.h,
                          )
                        : SvgPicture.asset(
                            "assets/icons/eye_open.svg",
                            colorFilter: ColorFilter.mode(
                              _isFocused
                                  ? Color(0xff5690D1)
                                  : const Color(0xff8E8E93),

                              BlendMode.srcIn,
                            ),
                            width: 22.w,
                            height: 22.h,
                          ),
                  )
                : null,
            contentPadding: EdgeInsets.symmetric(
              vertical: 16.h,
              horizontal: 8.w,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide:  BorderSide(color: strokeColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide:  BorderSide(color: strokeColor ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: kPrimaryColor),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }
}
