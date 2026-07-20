import 'package:flutter/material.dart';

class StudentTile extends StatelessWidget {
  const StudentTile({
    super.key,
    required this.name,
    this.studentId,
    this.grade,
    this.section,
    this.image,
    this.onTap,
    this.child,
  });

  final String name;
  final String? studentId;
  final String? grade;
  final String? section;
  final ImageProvider? image;
  final VoidCallback? onTap;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0.02,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: theme.colorScheme.primaryContainer,
                backgroundImage: image,
                child: child,
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    if (studentId != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        studentId!,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],

                    if (grade != null || section != null) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (section != null)
                            _Badge(
                              text: section!,
                              backgroundColor: theme.colorScheme.secondaryContainer,
                              textColor:
                                  theme.colorScheme.onSecondaryContainer,
                            ),

                          if (grade != null)
                            _Badge(
                              text: grade!,
                              backgroundColor: theme.colorScheme.primary
                                  .withValues(alpha: .12),
                              textColor: theme.colorScheme.primary,
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 12),

              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: theme.colorScheme.onSurface.withValues(alpha: .45),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.text,
    required this.backgroundColor,
    required this.textColor,
  });

  final String text;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}