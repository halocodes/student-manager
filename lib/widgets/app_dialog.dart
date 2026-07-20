import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/widgets/app_button.dart';

class DeleteDialog extends StatelessWidget {
  const DeleteDialog({
    super.key,
    required this.studentName,
    required this.onDelete,
    required this.title,
  });

  final String studentName;
  final VoidCallback onDelete;

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 34,
              backgroundColor: theme.colorScheme.error.withValues(alpha: .12),
              child: Icon(
                Icons.delete_outline_rounded,
                size: 34,
                color: theme.colorScheme.error,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Are you sure you want to delete\n$studentName?\n\nThis action cannot be undone.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: .75),
                height: 1.5,
              ),
            ),

            const SizedBox(height: 28),

            Row(
              children: [
                Expanded(
                  child: AppButton(
                    foregroundColor: AppColors.textPrimary,
                    backgroundColor: AppColors.surface,
                    text: 'Cancel',
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: AppButton(
                    foregroundColor: AppColors.surface,
                    backgroundColor: theme.colorScheme.error,
                    text: 'Delete',
                    onPressed: onDelete,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
