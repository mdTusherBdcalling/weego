import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/pages/login_page.dart';
import 'package:weego/pages/signup_page.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            
            children: [
              Spacer(flex: 3,),
              CommonImage(imagePath: "assest/image/Logo.png",isAsset: true,),
              Spacer(),
              commonButton(
                'Login'.tr, 
                onTap: () {
                  navigateToPage(LoginPage());
                },
              ),
              const SizedBox(height: 16),
              commonButton(
                'Create Account'.tr,
            color: AppColors.boarderButtonLight,
            boarder: Border.all(width: 3,color: AppColors.primary),
                onTap: () {
                  navigateToPage(SignUpPage());
                },
              ),
              const SizedBox(height: 20),
             commonText("Continue without registration".tr,color: AppColors.white),
              const SizedBox(height: 32),
              // Language switcher example
            Spacer(flex: 3,),
            ],
          ),
        ),
      ),
    );
  }
}
