import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class VerifyCodePage extends StatefulWidget {
  const VerifyCodePage({super.key});

  @override
  State<VerifyCodePage> createState() => _VerifyCodePageState();
}

class _VerifyCodePageState extends State<VerifyCodePage> {
  final codeController = TextEditingController();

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
                  commonText(
                    'Enter code'.tr,
                    color: AppColors.white,
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Verification code field
              commonTextfield(
                'Verification Code'.tr,
                codeController,
              ),
              const SizedBox(height: 8),

              // Resend code
              // Align(
              //   alignment: Alignment.centerRight,
              //   child: GestureDetector(
              //     onTap: () {
              //       // TODO: Resend code logic
              //     },
              //     child: commonText(
              //       'Resend code'.tr,
              //       color: AppColors.primary,
              //       size: 14,
              //       isBold: true,
              //     ),
              //   ),
              // ),
              const SizedBox(height: 24),

              // Submit button
              commonButton(
                'Verify Code'.tr,
                onTap: () {
                  // TODO: Verify code logic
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
