import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/core/extensions/context_extension.dart';

class ClassTiles extends StatelessWidget {
  const ClassTiles({
    super.key,
    required this.items,
    this.title = 'Information',
  });

  final String title;
  final List<ClassInfoItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyle.headline3.copyWith(fontSize: 15)),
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
                            if (item.prefixValue != null) ...[
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: context.color.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  item.prefixValue,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 8),
                            ],
                            Text(
                              item.label,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            if (item.suffixIcon != null)
                              Icon(item.suffixIcon, size: 17),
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

class ClassInfoItem {
  const ClassInfoItem({
    required this.label,
    this.value,
    this.prefixValue,
    this.suffixIcon,
    this.onTap,
  });

  final String label;
  final String? value;
  final IconData? prefixValue;
  final IconData? suffixIcon;
  final void Function()? onTap;
}
