import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpFieldController {
  final TextEditingController textController = TextEditingController();

  String get value => textController.text;

  void clear() => textController.clear();

  void setValue(String value) {
    textController.text = value;
  }

  void dispose() {
    textController.dispose();
  }
}

class OtpField extends StatefulWidget {
  final int length;
  final bool hasError;
  final String? errorText;

  final OtpFieldController? controller;

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  const OtpField({
    super.key,
    this.length = 4,
    this.hasError = false,
    this.errorText,
    this.controller,
    this.onChanged,
    this.onCompleted,
  });

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> with TickerProviderStateMixin {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();

  late AnimationController shakeController;
  late AnimationController cursorController;

  bool _isFocused = false;
  bool _isUserInteracted = false;

  @override
  void initState() {
    super.initState();

    _controller = widget.controller?.textController ?? TextEditingController();

    shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    cursorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    /// 👇 focus listener
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;

        if (_isFocused) {
          cursorController.repeat(reverse: true);
        } else {
          cursorController.stop();
        }
      });
    });
  }

  @override
  void didUpdateWidget(covariant OtpField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.hasError) {
      shakeController.forward(from: 0);
    }
  }

  void _onChanged(String value) {
    // Handle paste
    if (value.length > widget.length) {
      value = value.substring(0, widget.length);
      _controller.text = value;
      _controller.selection = TextSelection.fromPosition(
        TextPosition(offset: value.length),
      );
    }

    setState(() {});

    widget.onChanged?.call(value);

    if (value.length == widget.length) {
      widget.onCompleted?.call(value);
      _focusNode.unfocus();
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    _focusNode.dispose();
    shakeController.dispose();
    cursorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedBuilder(
          animation: shakeController,
          builder: (context, child) {
            final offset = (shakeController.value * 2 - 1) * 8;
            return Transform.translate(offset: Offset(offset, 0), child: child);
          },
          child: GestureDetector(
            onTap: () {
              _focusNode.requestFocus();
              setState(() {
                _isUserInteracted = true;
              });
            },
            child: Stack(
              children: [
                /// Hidden Input
                Opacity(
                  opacity: 0,
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    keyboardType: TextInputType.number,
                    maxLength: widget.length,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: _onChanged,
                  ),
                ),

                /// UI Boxes
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(widget.length, (i) {
                    final isFilled = i < _controller.text.length;

                    final isActive =
                        _isFocused &&
                        _isUserInteracted &&
                        _controller.text.length == i;

                    final char = isFilled ? _controller.text[i] : "";

                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 6.w),
                      width: 60.w,
                      height: 55.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(
                          color: widget.hasError
                              ? Colors.red
                              : isFilled
                              ? const Color(0xffC7C7CC)
                              : isActive
                              ? const Color(0xff8BB8E8)
                              : const Color(0xffC7C7CC),
                          width: 2,
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          /// Text
                          Text(
                            char,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          /// Cursor
                          if (_isFocused && isActive && !isFilled)
                            FadeTransition(
                              opacity: cursorController,
                              child: Container(
                                width: 2.w,
                                height: 20.h,
                                color: Colors.blue,
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),

        /// Error Text
        if (widget.hasError && widget.errorText != null) ...[
          SizedBox(height: 8.h),
          Text(
            widget.errorText!,
            style: TextStyle(color: Colors.red, fontSize: 12.sp),
          ),
        ],
      ],
    );
  }
}
