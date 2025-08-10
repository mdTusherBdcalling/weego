import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool rememberMe = false;
  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: authAppBar('Create Account'.tr),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            spacing: 4,
            children: [
              SizedBox(height: 30,),
              CommonImage(imagePath: "assest/image/onlylogo.png",isAsset: true,),
              SizedBox(height: 40,),
              commonTextfield(
                'E-mail / Phone Number'.tr,
                emailController,
          
              ),
              const SizedBox(height: 16),
        
              commonTextfield(
                'Password'.tr,
                passwordController,
        
                isPasswordVisible: isPasswordHidden,
                issuffixIconVisible: true,
                changePasswordVisibility: () {
                  setState(() => isPasswordHidden = !isPasswordHidden);
                },
              ),
              const SizedBox(height: 16),
        
              commonTextfield(
                'Confirm Password'.tr,
                confirmPasswordController,
             
                isPasswordVisible: isConfirmPasswordHidden,
                issuffixIconVisible: true,
                changePasswordVisibility: () {
                  setState(() => isConfirmPasswordHidden = !isConfirmPasswordHidden);
                },
              ),
        
              Row(
                children: [
                  commonCheckbox(
                    value: rememberMe,
                    onChanged: (val) => setState(() => rememberMe = val ?? false),
                    label: 'Remember me'.tr,
                  ),
                ],
              ),
              const SizedBox(height: 24),
        
              commonButton(
                'Register'.tr,
                
                
                onTap: () {
                  // TODO: Handle register logic
                },
              ),
              const SizedBox(height: 32),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 100,height: 1,color: AppColors.primary,),
            SizedBox(width: 16,),
            commonText("Log in with".tr,color: AppColors.white),
            SizedBox(width: 16,),
            Container(width: 100,height: 1,color: AppColors.primary,),
          ],
        ),
        
              Center(child: commonText('Sign in with'.tr, size: 14)),
              const SizedBox(height: 12),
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
        
              commonRichText(textAlign: TextAlign.center,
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
                    isBold: true,haveUnderline: true,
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
