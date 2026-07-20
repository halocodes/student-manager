import 'package:flutter/material.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/theme/app_textstyle.dart';
import 'package:student_manager/widgets/app_back_button.dart';
import 'package:student_manager/widgets/app_class_card.dart';
import 'package:student_manager/widgets/app_floating_button.dart';
import 'package:student_manager/widgets/app_text_field.dart';

class Classes extends StatelessWidget {
  const Classes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LiquidPullToRefresh(
          onRefresh: () async {},

          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppBackButton(),
                    Icon(Icons.notifications_outlined, size: 30),
                  ],
                ),

                SizedBox(height: AppSpacing.lg),

                Text('Classes', style: AppTextStyle.headline1),

                Text(
                  'Manage school classes',
                  style: AppTextStyle.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),

                SizedBox(height: AppSpacing.lg),

                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        prefixIcon: Icons.search,
                        hintText: 'Search clases...',
                      ),
                    ),
                    SizedBox(width: AppSpacing.md),

                    AppFloatingActionButton(
                      onTap: () {
                        Navigator.pushNamed(context, '/add-class');
                      },
                    ),
                  ],
                ),

                SizedBox(height: AppSpacing.lg),
                SizedBox(height: AppSpacing.lg),

                AppClassCard(
                  title: 'JSS 2A',
                  teacherName: 'teacherName',
                  currentStudents: 20,
                  totalStudents: 32,
                  avatar: AssetImage('assetName'),
                  onTap: () {
                    Navigator.pushNamed(context, '/class-details');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
