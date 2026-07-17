import 'dart:async';

import 'package:flutter/material.dart';
import 'package:student_manager/core/constants/padding.dart';
import 'package:student_manager/core/extensions/context_extension.dart';
import 'package:student_manager/core/routes/app_routes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
     Timer(
   const Duration(seconds: 3),(){
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  });
    return Scaffold(backgroundColor: context.color.surface, body: SafeArea(child: Padding(padding: AppPadding.screen, child: Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
        Image.asset('assets/images/logo.jpeg',)
      ],),
    ),)),);
  }
}
