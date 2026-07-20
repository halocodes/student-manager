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
  hintText: 'Enter first name',
  prefixIcon: Icons.email_outlined,
  keyboardType: TextInputType.emailAddress,
),

 SizedBox(height: 
      AppSpacing.xl,),

    AppTextField(
  controller: TextEditingController(),
  labelText: 'Last Name',
  hintText: 'Enter your last name',
  prefixIcon: Icons.email_outlined,
  keyboardType: TextInputType.emailAddress,
),

 SizedBox(height: 
      AppSpacing.xl,),
   AppTextField(
  controller: TextEditingController(),
  labelText: 'Email',
  hintText: 'Enter your email',
  prefixIcon: Icons.email_outlined,
  keyboardType: TextInputType.emailAddress,
),

       SizedBox(height: 
      AppSpacing.xl,),

 AppTextField(
  controller: TextEditingController(),
  labelText: 'Password',

  hintText: 'Enter your password',
  prefixIcon: Icons.lock_outline,
  obscureText: true,
),

    SizedBox(height: 
      AppSpacing.xl,),

       AppTextField(
  controller: TextEditingController(),
  labelText: 'Confirm Password',
  hintText: 'Confirm your password',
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