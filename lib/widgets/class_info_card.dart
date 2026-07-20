import 'package:flutter/material.dart';

class ClassInfoCard extends StatelessWidget {
  const ClassInfoCard({
    super.key,
    required this.teacherName,
    required this.capacity,
    required this.students,
    required this.availableSeats,
    this.teacherImage,
  });

  final String teacherName;
  final int capacity;
  final int students;
  final int availableSeats;
  final ImageProvider? teacherImage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0.02,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _InfoRow(
              title: 'Class Teacher',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    teacherName,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 12,
                    backgroundImage: teacherImage,
                    child: teacherImage == null
                        ? const Icon(Icons.person, size: 14)
                        : null,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            _InfoRow(
              title: 'Capacity',
              value: '$capacity Students',
            ),

            const SizedBox(height: 14),

            _InfoRow(
              title: 'Students',
              value: '$students Students',
            ),

            const SizedBox(height: 14),

            _InfoRow(
              title: 'Available Seats',
              value: '$availableSeats Students',
              valueColor: theme.colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.title,
    this.value,
    this.trailing,
    this.valueColor,
  });

  final String title;
  final String? value;
  final Widget? trailing;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        if (trailing != null)
          trailing!
        else
          Text(
            value ?? '',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
      ],
    );
  }
}