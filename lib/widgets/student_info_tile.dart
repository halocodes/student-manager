import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/textstyles.dart';

class StudentInfoCard extends StatelessWidget {
  const StudentInfoCard({
    super.key,
    required this.items,
    this.title = 'Information',
  });

  final String title;
  final List<InfoItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyle.headline3.copyWith(
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 5),
        Card(
          elevation: 0,
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = items[index];

              return GestureDetector(
                onTap: item.onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            if (item.prefixIcon != null) ...[
                              Icon(
                                item.prefixIcon,
                                size: 24,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 8),
                            ],
                            Text(
                              item.label,
                              style: theme.textTheme.bodyMedium,
                            ),
                         const Spacer(),
                            if (item.suffixIcon != null)
                          Icon(
                            item.suffixIcon,
                            size: 17,
                          ),

                        if (item.switchValue != null)
                          Switch(
                           materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            value: item.switchValue!,
                            onChanged: item.onChanged,
                            activeThumbColor: Colors.green,
                          ),
                          ],
                        ),
                      ),
                      if (item.value != null)
                        Text(
                          item.value!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class InfoItem {
  const InfoItem({
    required this.label,
    this.value,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.switchValue,
    this.onChanged
  });

  final String label;
  final String? value;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool? switchValue;
  final void Function(bool)? onChanged;
  final void Function()? onTap;

}