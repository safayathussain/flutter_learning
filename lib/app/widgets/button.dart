 
import 'package:flutter/material.dart';
import 'package:learning/app/constants/colors.dart';

enum ButtonSize { sm, md, lg, xl }

class Button extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final String buttonType;
  final bool isFullWidth;
  final ButtonSize size;

  const Button({
    super.key,
    this.text = "",
    this.buttonType = "primary",
    this.onPressed,
    this.isFullWidth = false,
    this.size = ButtonSize.md,
  });

  double get height {
    switch (size) {
      case ButtonSize.sm:
        return 30;
      case ButtonSize.md:
        return 35;
      case ButtonSize.lg:
        return 42;
      case ButtonSize.xl:
        return 50;
    }
  }

  EdgeInsets get padding {
    switch (size) {
      case ButtonSize.sm:
        return const EdgeInsets.symmetric(horizontal: 12);
      case ButtonSize.md:
        return const EdgeInsets.symmetric(horizontal: 20);
      case ButtonSize.lg:
        return const EdgeInsets.symmetric(horizontal: 28);
      case ButtonSize.xl:
        return const EdgeInsets.symmetric(horizontal: 36);
    }
  }

  double get fontSize {
    switch (size) {
      case ButtonSize.sm:
        return 12;
      case ButtonSize.md:
        return 14;
      case ButtonSize.lg:
        return 16;
      case ButtonSize.xl:
        return 18;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPrimary = buttonType == "primary";
    final isSecondary = buttonType == "secondary";
    final isDanger = buttonType == "danger";

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: padding,
          side: BorderSide(
            color: isPrimary || isDanger
                ? Colors.transparent
                : isSecondary
                    ? AppColors.primary
                    : Colors.white,
            width: 1,
          ),
          textStyle: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          foregroundColor: isPrimary || isDanger
              ? Colors.white
              : isSecondary
                  ? AppColors.primary
                  : Colors.black,
          backgroundColor: isPrimary
              ? AppColors.primary
              : isSecondary
                  ? Colors.white
                  : isDanger
                      ? AppColors.danger
                      : Colors.white,
        ),
        child: Text(text),
      ),
    );
  }
} 