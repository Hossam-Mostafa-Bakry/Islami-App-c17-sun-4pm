import 'package:flutter/material.dart';
import 'package:islami_app_c17_sun_4pm/layout/layout_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  /// Flutter Life Cycle
  ///

  @override
  void initState() {
    super.initState();

    /// Wait for 2 seconds
    /// Then navigate to Home View
    Future.delayed(Duration(seconds: 2), () {
      /// Navigate to Home View
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return LayoutView();
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/splash_background_img.png'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
