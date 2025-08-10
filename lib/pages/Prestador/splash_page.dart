import 'package:flutter/material.dart';
import 'package:weego/utils/colors.dart';

class ProviderSplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 60),
          child: Image.asset('assest/image/splash_logo.png')),
      ),
    );
  }
}
