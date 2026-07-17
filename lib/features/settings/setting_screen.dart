import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/padding.dart';
import 'package:student_manager/core/constants/textstyles.dart';

import 'package:student_manager/widgets/app_setting_dropdown.dart';
import 'package:student_manager/widgets/student_info_tile.dart';





class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Padding(padding: AppPadding.page, 
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 40,),
          Text('Appearance', style: AppTextStyle.headline3.copyWith(fontSize: 15),),
          SizedBox(height: 6,),
          AppSettingDropdown(
          title: 'Theme',
          leadingIcon: Icons.palette_outlined,
          value: 'System',
          items: const [
            'Light',
            'Dark',
            'System',
          ],
          onSelected: (value) {
            // Change theme here
          },
  ),
          SizedBox(height: AppSpacing.xxl,),
  
  StudentInfoCard(items: [
    InfoItem(label: 'Notifications', switchValue: true, onChanged: (p0) {
      
    },),
    InfoItem(label: 'About App', suffixIcon: Icons.arrow_forward_ios),
    InfoItem(label: 'Privacy Policy', suffixIcon: Icons.arrow_forward_ios),
    InfoItem(label: 'Terms of Service', suffixIcon: Icons.arrow_forward_ios),

  ], title: 'General',)


       ],),
      ),
    )
    );
  }

}