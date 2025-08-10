import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class CreateProfilePage extends StatefulWidget {
  const CreateProfilePage({super.key});

  @override
  State<CreateProfilePage> createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends State<CreateProfilePage> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController(text: '+52');
  final dobController = TextEditingController();

  // Placeholder for profile image, you can replace with real image picker logic
  ImageProvider profileImage = NetworkImage('https://tse3.mm.bing.net/th/id/OIP.kN8tEO6_wPf1PMEofLrdTgHaGh?cb=thfvnext&rs=1&pid=ImgDetMain&o=7&rm=3');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: authAppBar('Create Profile'.tr),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                // TODO: implement image picker
              },
              child: CircleAvatar(
                radius: 60,
                backgroundImage: profileImage,
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.camera_alt, color: AppColors.black, size: 20),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
Row(
  children: [
    commonText('Full Name'.tr, color: AppColors.white, size: 16),
    commonText(" *", color: AppColors.error, size: 21),
  ],
),
SizedBox(height: 8),
commonTextfield(
  'Name Lastname'.tr,
  fullNameController,
),
const SizedBox(height: 16),

Row(
  children: [
    commonText('Email'.tr, color: AppColors.white, size: 16),
    commonText(" *", color: AppColors.error, size: 21),
  ],
),
SizedBox(height: 8),
commonTextfield(
  'example@weego.com'.tr,
  emailController,
  keyboardType: TextInputType.emailAddress,
),
const SizedBox(height: 16),

Row(
  children: [
    commonText('Phone Number'.tr, color: AppColors.white, size: 16),
    commonText(" *", color: AppColors.error, size: 21),
  ],
),
SizedBox(height: 8),
commonTextfield(
  '+52',
  phoneController,
  keyboardType: TextInputType.phone,
),
const SizedBox(height: 16),

Row(
  children: [
    commonText('Date of Birth'.tr, color: AppColors.white, size: 16),
    commonText(" *", color: AppColors.error, size: 21),
  ],
),
SizedBox(height: 8),
commonTextfield(
  'dd/mm/yyyy'.tr,
  dobController,
  keyboardType: TextInputType.datetime,
),

            const SizedBox(height: 16),

            commonText(
              'You can complete your profile later'.tr,
              color: AppColors.white,
              size: 14,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            commonButton(
              'Continue'.tr,
              width: 120,height: 40,
              onTap: () {
                // TODO: handle continue logic
              },
            ),
            const SizedBox(height: 24),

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
                      // TODO: Navigate to Terms and Conditions page
                    },
                ),
                RichTextPart(
                  text: ' & '.tr,
                  size: 12,
                  color: AppColors.white,
                ),
                RichTextPart(
                  text: 'Privacy Policy'.tr,
                  size: 12,
                  color: AppColors.white,
                  isBold: true,
                  haveUnderline: true,
                  clickRecognized: TapGestureRecognizer()
                    ..onTap = () {
                      // TODO: Navigate to Privacy Policy page
                    },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
