import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/padding.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/core/routes/app_routes.dart';
import 'package:student_manager/widgets/app_button.dart';
import 'package:student_manager/widgets/app_text_field.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    // ColorScheme theme = context.color;
    return Scaffold(
      body: SafeArea(child: Padding(padding: AppPadding.page, child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      Text('Create Account', style: AppTextStyle.headline1,),
      SizedBox(height: 
      AppSpacing.xs,),
      Text('Fill in your details to register', style: AppTextStyle.bodyLarge.copyWith(
        color: AppColors.textSecondary
      ),),
      SizedBox(height: 
      AppSpacing.huge,),

      AppTextField(
  controller: TextEditingController(),
  labelText: 'First Name',
  prefixIcon: Icons.email_outlined,
  keyboardType: TextInputType.emailAddress,
),

 SizedBox(height: 
      AppSpacing.xl,),

    AppTextField(
  controller: TextEditingController(),
  labelText: 'Last Name',
  prefixIcon: Icons.email_outlined,
  keyboardType: TextInputType.emailAddress,
),

 SizedBox(height: 
      AppSpacing.xl,),
   AppTextField(
  controller: TextEditingController(),
  labelText: 'Email',
  prefixIcon: Icons.email_outlined,
  keyboardType: TextInputType.emailAddress,
),

       SizedBox(height: 
      AppSpacing.xl,),

 AppTextField(
  controller: TextEditingController(),
  hintText: 'Password',
  prefixIcon: Icons.lock_outline,
  obscureText: true,
),

    SizedBox(height: 
      AppSpacing.xl,),

       AppTextField(
  controller: TextEditingController(),
  hintText: 'Confirm Password',
  prefixIcon: Icons.lock_outline,
  obscureText: true,
),

    SizedBox(height: 
      AppSpacing.xxl,),

AppButton(text: 'Register', onPressed: (){}),

Spacer(),
    Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Text('''Already have an account?'''),
      SizedBox(width: AppSpacing.md,),
      GestureDetector(
        onTap: () {
          Navigator.of(context).pushReplacementNamed(AppRoutes.login);
        },
        child: Text('Login', style: AppTextStyle.button.copyWith(color: context.color.primary),))
    ],),
  ],),
)
    ),);
  }

}