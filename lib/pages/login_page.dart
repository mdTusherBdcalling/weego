import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/pages/ForgetPasswordPage.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;
  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: authAppBar('Login'.tr),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            spacing: 5,
            children: [
        
              CommonImage(imagePath: "assest/image/onlylogo.png", isAsset: true),
              const SizedBox(height: 40),

              // Email field
              commonTextfield(
                'E-mail / Phone Number'.tr,
                emailController,
              ),
              const SizedBox(height: 16),

              // Password field
              commonTextfield(
                'Password'.tr,
                passwordController,
                isPasswordVisible: isPasswordHidden,
                issuffixIconVisible: true,
                changePasswordVisibility: () {
                  setState(() => isPasswordHidden = !isPasswordHidden);
                },
              ),
              // Remember me & Forgot password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  commonCheckbox(
                    value: rememberMe,
                    onChanged: (val) => setState(() => rememberMe = val ?? false),
                    label: 'Remember me'.tr,
                  ),
                  GestureDetector(
                    onTap: () {
                      navigateToPage(ForgetPasswordPage());
                    },
                    child: commonText('Forgot my password'.tr,
                        color: AppColors.white, size: 14),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Login button
              commonButton(
                'Login'.tr,
                onTap: () {
                  // TODO: Login logic
                },
              ),

              const SizedBox(height: 32),

              // Divider with text
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 100, height: 2, color: AppColors.primary),
                  const SizedBox(width: 16),
                  commonText("Sign in with".tr, color: AppColors.white),
                  const SizedBox(width: 16),
                  Container(width: 100, height: 2, color: AppColors.primary),
                ],
              ),

              const SizedBox(height: 12),

              // Social login buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  socialSignInButton(
                    assetPath: 'assest/image/apple.png',
                    onTap: () {
                      // TODO: Apple sign-in
                    },
                  ),
                  const SizedBox(width: 16),
                  socialSignInButton(
                    assetPath: 'assest/image/Google.png',
                    onTap: () {
                      // TODO: Google sign-in
                    },
                  ),
                ],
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

  Widget socialSignInButton({
    required String assetPath,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Image.asset(
        assetPath,
        width: 100,
      ),
    );
  }
}
