import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/pages/verify_code_page.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final contactController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: authAppBar('Login'.tr),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            children: [
              const SizedBox(height: 30),
              CommonImage(
                imagePath: "assest/image/onlylogo.png",
                isAsset: true,
              ),
              const SizedBox(height: 40),

              // Subtitle
              Row(
                children: [
                  SizedBox(width: 10,),
                  commonText(
                    'Enter your email or phone number'.tr,
                    color: AppColors.white,
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Input field
              commonTextfield(
                'E-mail / Phone Number'.tr,
                contactController,
              ),
              const SizedBox(height: 24),

              // Send code button
              commonButton(
                'Send code'.tr,
                onTap: () {
                  navigateToPage(VerifyCodePage());
                },
              ),

              const SizedBox(height: 48),

              // Terms and Privacy
              commonRichText(
                textAlign: TextAlign.center,
                parts: [
                  RichTextPart(
                    text: 'By continuing, you agree to our'.tr + '\n',
                    size: 12,
                    color: AppColors.white,
                  ),
                  RichTextPart(
                    text: 'Terms and Conditions'.tr,
                    size: 12,
                    color: AppColors.white,
                    isBold: true,
                    haveUnderline: true,
                    clickRecognized: TapGestureRecognizer()
                      ..onTap = () {
                        // TODO: Navigate to Terms page
                      },
                  ),
                  RichTextPart(
                    text: ' & ',
                    size: 12,
                    color: AppColors.white,
                  ),
                  RichTextPart(
                    text: 'Privacy Policy'.tr,
                    size: 12,
                    haveUnderline: true,
                    color: AppColors.white,
                    isBold: true,
                    clickRecognized: TapGestureRecognizer()
                      ..onTap = () {
                        // TODO: Navigate to Privacy page
                      },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
