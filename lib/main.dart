import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:student_manager/core/routes/app_routes.dart';
import 'package:student_manager/features/class/students/state/student_provider.dart';
import 'package:student_manager/theme/apptheme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp
  ]);
  runApp(
    ChangeNotifierProvider(create: (ctx){
      return StudentProvider();
    }, child: 
    const MyApp()
    ,)
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,initialRoute: AppRoutes.splash, routes: AppRoutes.routes,
    themeMode: ThemeMode.light,
    theme: AppTheme.lightTheme,
    darkTheme: AppTheme.darkTheme,
    );
  }
}