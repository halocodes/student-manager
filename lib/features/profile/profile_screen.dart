import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/border_radius.dart';
import 'package:student_manager/core/constants/padding.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/widgets/student_info_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.page,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: AlignmentGeometry.center,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage('assets/images/student2.jpg'),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Gabriel Thomas',
                  style: AppTextStyle.headline3.copyWith(
                    letterSpacing: -0.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Text(
                  'thomasgabriel@gmail.com',
                  style: AppTextStyle.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: AppSpacing.sm),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text(
                    'Grade 10',
                    style: AppTextStyle.headline3.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.lg),

                StudentInfoCard(
                  title: 'Account',
                  items: [
                    InfoItem(
                      label: 'Edit Profile',
                      prefixIcon: Icons.edit,
                      suffixIcon: Icons.arrow_forward_ios,
                      onTap: () {},
                    ),
                    InfoItem(
                      label: 'Change Passowrd',
                      prefixIcon: Icons.change_circle,
                      suffixIcon: Icons.arrow_forward_ios,
                    ),
                    InfoItem(
                      label: 'Logout',
                      prefixIcon: Icons.logout,
                      suffixIcon: Icons.arrow_forward_ios,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
