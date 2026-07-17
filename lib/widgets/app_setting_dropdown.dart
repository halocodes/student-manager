import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appcolors.dart';

class AppSettingDropdown extends StatelessWidget {
  const AppSettingDropdown({
    super.key,
    required this.title,
    required this.leadingIcon,
    required this.value,
    required this.items,
    required this.onSelected,
  });

  final String title;
  final IconData leadingIcon;
  final String value;
  final List<String> items;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 0.5, color: AppColors.textSecondary.withValues(alpha: .7)),
        borderRadius: BorderRadius.circular(12)
      ),
      child: 
         Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 10,
          ),
          child: Row(
            children: [
              Icon(
                leadingIcon,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 14),
      
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium,
                ),
              ),
      
              DropdownMenu<String>(
                initialSelection: value,
                onSelected: (selected) {
                  if (selected != null) {
                    onSelected(selected);
                  }
                },
                dropdownMenuEntries: items
                    .map(
                      (e) => DropdownMenuEntry(
                        value: e,
                        label: e,
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      );
    
  }
}