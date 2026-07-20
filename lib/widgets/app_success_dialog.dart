import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/border_radius.dart';
import 'package:student_manager/core/constants/textstyles.dart';

class AppSuccessDialog extends StatelessWidget {
  const AppSuccessDialog({
    super.key,
    required this.title,
    required this.message,
    this.buttonText = 'Okay',
    this.onPressed,
  });

  final String title;
  final String message;
  final String buttonText;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      contentPadding: const EdgeInsets.all(24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F8EE),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle,
              color: AppColors.success,
              size: 50,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          Text(
            title,
            style: AppTextStyle.headline3,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            message,
            style: AppTextStyle.bodyMedium,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.xl),

          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed:
                  onPressed ??
                  () {
                    Navigator.pop(context);
                  },
              child: Text(buttonText),
            ),
          ),
        ],
      ),
    );
  }
}
