import 'package:flutter/material.dart';
import 'package:islami_app_c17_sun_4pm/splash/splash_view.dart';

import 'core/theme/theme_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islami',
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.themeData,
      home: SplashView(),
    );
  }
}
