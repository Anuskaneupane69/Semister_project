import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:semester_project/pages/dashboard_page.dart';
import 'package:semester_project/pages/login_page.dart';
import 'package:semester_project/pages/signup_page.dart';
import 'package:semester_project/themes/themedata.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    // home : SignupPage(),
    // home : LoginPage(),
    theme: AppTheme.lightTheme,
    home : DashboardPage(),
    debugShowCheckedModeBanner: false,
    );
  }
}