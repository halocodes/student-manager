import 'package:flutter/material.dart';
import 'package:student_manager/theme/app_textstyle.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.enabled = true,
    this.width = double.infinity,
    this.backgroundColor,
    this.foregroundColor,
    this.textColor,

    
  });

  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;

  /// For widgets like Image.asset(), SvgPicture, etc.
  final Widget? leading;

  final bool isLoading;
  final bool enabled;
  final double width;

  /// Optional button colors
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: enabled && !isLoading ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
        ),
        child: isLoading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: 12),
                  ] else if (icon != null) ...[
                    Icon(icon, size: 26,),
                    const SizedBox(width: 12),
                  ],
                  Text(
                    text,
                    style: AppTextStyle.button.copyWith(color: textColor,
                    fontSize: 16
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}