import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class EditProfilePage extends StatefulWidget {
  final bool isVerified;
  final String userName;

  const EditProfilePage({
    super.key,
    this.isVerified = false,
    this.userName = 'Joaquín',
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final genderController = TextEditingController();
  final aboutController = TextEditingController();
  final availabilityStartController = TextEditingController(text: "08:00");
  final availabilityEndController = TextEditingController(text: "16:00");
  final coverageController = TextEditingController();
  final certificateController = TextEditingController();

  ImageProvider profileImage = const NetworkImage(
    'https://tse3.mm.bing.net/th/id/OIP.kN8tEO6_wPf1PMEofLrdTgHaGh?cb=thfvnext&rs=1&pid=ImgDetMain&o=7&rm=3',
  );


final List<String> timeSlots = [
  "00:00", "00:30",
  "01:00", "01:30",
  "02:00", "02:30",
  "03:00", "03:30",
  "04:00", "04:30",
  "05:00", "05:30",
  "06:00", "06:30",
  "07:00", "07:30",
  "08:00", "08:30",
  "09:00", "09:30",
  "10:00", "10:30",
  "11:00", "11:30",
  "12:00", "12:30",
  "13:00", "13:30",
  "14:00", "14:30",
  "15:00", "15:30",
  "16:00", "16:30",
  "17:00", "17:30",
  "18:00", "18:30",
  "19:00", "19:30",
  "20:00", "20:30",
  "21:00", "21:30",
  "22:00", "22:30",
  "23:00", "23:30",
];
List<String> certificates = [];


  @override
  Widget build(BuildContext context) {
    final verificationBoxColor = const Color(0xFFB6A5FF);
    final verificationTextColor = Colors.white;

    return Scaffold(
      appBar: authAppBar(
        'My profile'.tr,
        textColor: AppColors.black,
        iconColor: AppColors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Photo
            Center(
              child: GestureDetector(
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
                      child: Icon(Icons.camera_alt,
                          color: AppColors.black, size: 20),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Full Name
            commonText('Full Name'.tr, size: 14),
            const SizedBox(height: 8),
            commonTextfield('Name Lastname'.tr, nameController,
                fillColor: Colors.transparent),
            const SizedBox(height: 16),

            // Date of Birth
            commonText('Date of Birth'.tr, size: 14),
            const SizedBox(height: 8),
            commonTextfield(
              'dd/mm/yyyy'.tr,
              dobController,
              fillColor: Colors.transparent,
              keyboardType: TextInputType.datetime,
            ),
            const SizedBox(height: 16),

            // Gender
            commonText('Gender'.tr, size: 14),
            const SizedBox(height: 8),
            commonDropdown(
              hintText: 'select an option'.tr,
              items: ['Male'.tr, 'Female'.tr, 'Other'.tr],
              
              
              value: genderController.text.isEmpty ? null : genderController.text,
              onChanged: (value) {
                setState(() {
                  genderController.text = value ?? '';
                });
              },
            ),
            const SizedBox(height: 16),


            // About Me
            commonTextfield(
              'About me'.tr,
              aboutController,
              fillColor: Colors.transparent,
              maxLine: 3,
            ),
            const SizedBox(height: 16),

            // Availability
            commonText('Availability schedule'.tr, size: 14),
            const SizedBox(height: 8),
        Row(
  children: [
    Expanded(
      child: commonDropdown(
        hintText: 'Start Time'.tr,
        items: timeSlots,
        value: availabilityStartController.text.isEmpty
            ? null
            : availabilityStartController.text,
        onChanged: (value) {
          setState(() {
            availabilityStartController.text = value ?? '';
          });
        },
      ),
    ),
    const SizedBox(width: 8),
    commonText('-', color: AppColors.white, size: 18),
    const SizedBox(width: 8),
    Expanded(
      child: commonDropdown(
        hintText: 'End Time'.tr,
        items: timeSlots,
        value: availabilityEndController.text.isEmpty
            ? null
            : availabilityEndController.text,
        onChanged: (value) {
          setState(() {
            availabilityEndController.text = value ?? '';
          });
        },
      ),
    ),
  ],
),

            const SizedBox(height: 16),

            // Coverage
            commonText('Coverage area'.tr, size: 14),
            const SizedBox(height: 8),
            commonTextfield(
                'State, Municipality, Neighborhood'.tr,
                coverageController,
                fillColor: Colors.transparent),
            const SizedBox(height: 16),

            // Certificates
            commonText('Do you have any certificate?'.tr, size: 14),
            const SizedBox(height: 8),
      
Row(
  children: [
    Expanded(
      child: commonTextfield(
        'Course/Certificate'.tr,
        certificateController,
        fillColor: Colors.transparent,
      ),
    ),
    const SizedBox(width: 8),
    GestureDetector(
      onTap: () {
        if (certificateController.text.trim().isNotEmpty) {
          setState(() {
            certificates.add(certificateController.text.trim());
            certificateController.clear();
          });
        }
      },
      child: const Icon(Icons.add_box_outlined),
    ),
    const SizedBox(width: 16),
  ],
),

const SizedBox(height: 8),

// Show certificates as chips
Wrap(
  spacing: 8,
  runSpacing: 8,
  children: certificates.map((cert) {
    return Chip(
      label: Text(cert),
      deleteIcon: const Icon(Icons.close),
      onDeleted: () {
        setState(() {
          certificates.remove(cert);
        });
      },
    );
  }).toList(),
),
            const SizedBox(height: 24),

            // Verification Box if not verified
            if (!widget.isVerified)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: verificationBoxColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    commonText(
                      'not_verified'.trParams({'name': widget.userName}),
                      size: 16,
                      color: verificationTextColor,
                      isBold: true,
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      'verification_info'.tr,
                      size: 12,
                      color: verificationTextColor,
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          // TODO: Acción verificar ahora
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.verified,
                                color: Colors.white, size: 18),
                            const SizedBox(width: 4),
                            commonText(
                              'verify_now'.tr,
                              size: 14,
                              color: verificationTextColor,
                              isBold: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 16),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: commonButton(
                    'Save changes'.tr,
                    onTap: () {
                      // TODO: Save changes
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: commonButton(
                    'Cancel'.tr,
                    onTap: () {
                      Navigator.pop(context);
                    },
                    color: AppColors.black,
                    textColor: AppColors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
