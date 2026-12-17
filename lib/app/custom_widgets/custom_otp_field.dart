import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Grouped 6-digit OTP input rendered as `3 boxes - 3 boxes`.
/// Uses a hidden interactive [TextField] so typing, paste, and backspace work
/// natively across iOS and Android keyboards.
class CustomOtpField extends StatefulWidget {
  const CustomOtpField({
    super.key,
    required this.controller,
    required this.focusNode,
    this.length = 6,
    this.hasError = false,
    this.onChanged,
    this.onCompleted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final int length;
  final bool hasError;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  @override
  State<CustomOtpField> createState() => _CustomOtpFieldState();
}

class _CustomOtpFieldState extends State<CustomOtpField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextUpdate);
    widget.focusNode.addListener(_onFocusUpdate);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextUpdate);
    widget.focusNode.removeListener(_onFocusUpdate);
    super.dispose();
  }

  void _onTextUpdate() {
    if (mounted) setState(() {});
  }

  void _onFocusUpdate() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final code = widget.controller.text;
    final hasFocus = widget.focusNode.hasFocus;

    return GestureDetector(
      onTap: () => widget.focusNode.requestFocus(),
      behavior: HitTestBehavior.opaque,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Off-visual interactive input capturing full 6-digit entry and paste
          Opacity(
            opacity: 0,
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: TextField(
                controller: widget.controller,
                focusNode: widget.focusNode,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(widget.length),
                ],
                onChanged: (value) {
                  widget.onChanged?.call(value);
                  if (value.length == widget.length) {
                    widget.onCompleted?.call(value);
                  }
                },
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < 3; i++)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i < 2 ? 8 : 0),
                    child: _OtpDigitBox(
                      digit: i < code.length ? code[i] : null,
                      isFocused: hasFocus && code.length == i,
                      hasError: widget.hasError,
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Container(
                  width: 9,
                  height: 1.6,
                  color: AppColors.tealAccent.withValues(alpha: 0.6),
                ),
              ),
              for (var i = 3; i < widget.length; i++)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: i > 3 ? 8 : 0),
                    child: _OtpDigitBox(
                      digit: i < code.length ? code[i] : null,
                      isFocused: hasFocus && code.length == i,
                      hasError: widget.hasError,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OtpDigitBox extends StatelessWidget {
  const _OtpDigitBox({
    required this.digit,
    required this.isFocused,
    required this.hasError,
  });

  final String? digit;
  final bool isFocused;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final isFilled = digit != null;
    final borderColor = hasError
        ? AppColors.errorRed
        : (isFilled || isFocused)
            ? AppColors.tealAccent
            : const Color(0xFFE3E8EE);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      height: 54,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: borderColor,
          width: (isFilled || isFocused) ? 1.6 : 1.1,
        ),
        boxShadow: [
          BoxShadow(
            color: (isFilled || isFocused)
                ? AppColors.tealAccent.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: isFilled
            ? Text(
                digit!,
                style: AppTextStyles.displayTitle(
                  color: AppColors.tealDark,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              )
            : isFocused
                ? Container(
                    width: 2,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppColors.tealAccent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  )
                : Text(
                    '-',
                    style: AppTextStyles.displayTitle(
                      color: AppColors.textPrimary.withValues(alpha: 0.55),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
      ),
    );
  }
}
