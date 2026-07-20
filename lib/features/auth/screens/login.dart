import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/appcolors.dart';
import 'package:student_manager/core/constants/appspacing.dart';
import 'package:student_manager/core/constants/padding.dart';
import 'package:student_manager/core/constants/textstyles.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/core/routes/app_routes.dart';
import 'package:student_manager/widgets/app_button.dart';
// import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/widgets/app_text_field.dart';
import 'package:student_manager/widgets/or_divider.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    // ColorScheme theme = context.color;
    return Scaffold(
      body: SafeArea(child: Padding(padding: AppPadding.page, child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      Text('Welcome Back 👋', style: AppTextStyle.headline1,),
      SizedBox(height: 
      AppSpacing.xs,),
      Text('Login to continue', style: AppTextStyle.bodyLarge.copyWith(
        color: AppColors.textSecondary
      ),),
      SizedBox(height: 
      AppSpacing.huge,),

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
      AppSpacing.md,),
 Row(
  mainAxisAlignment: MainAxisAlignment.end,
  children: [
  GestureDetector(onTap: () {
    
  }, child: Text('Forgort Password?', style: AppTextStyle.button.copyWith(
    color: context.color.primaryFixedDim
  )))
],),
 SizedBox(height: 
      AppSpacing.xxl,),
AppButton(text: 'Login', onPressed: (){
  //handle api call later

  Navigator.of(context).pushReplacementNamed('/wrapper');
}),

     SizedBox(height: 
      AppSpacing.xxl,),

    AppOrDivider(text: 'or',),
    SizedBox(height: 
      AppSpacing.xxl,),
      
AppButton(leading: Image.asset('assets/images/google.png', width: 25,), text: 'Login with Google', textColor: AppColors.textPrimary, onPressed: (){
}, backgroundColor: AppColors.surface,),

Spacer(),
    Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Text('''Don't have an account?'''),
      SizedBox(width: AppSpacing.md,),
      GestureDetector(
        onTap: () {
          Navigator.of(context).pushReplacementNamed(AppRoutes.register);
        },
        child: Text('Register', style: AppTextStyle.button.copyWith(color: context.color.primary),))
    ],),
  ],),
)
    ),);
  }

}