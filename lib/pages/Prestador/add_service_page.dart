import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart'; // Your colors file
import 'package:weego/widgets/common_widgets.dart'; // Your commonText and other widgets
import 'package:image_picker/image_picker.dart';


class AddServicePage extends StatefulWidget {
  final String userName;

  const AddServicePage({super.key, this.userName = 'Joaquín'});

  @override
  State<AddServicePage> createState() => _AddServicePageState();
}

class _AddServicePageState extends State<AddServicePage> {
  // Controllers
  final categoryController = TextEditingController();
  final serviceNameController = TextEditingController();
  final serviceDescriptionController = TextEditingController();
  final timeStartController = TextEditingController();
  final timeEndController = TextEditingController();
  final priceMinController = TextEditingController();
  final priceMaxController = TextEditingController();
  final ownToolsController = TextEditingController();
  final extraToolsController = TextEditingController();
  
List<String> extraToolsList = [];


XFile? beforeImage;
XFile? afterImage;

  // State variables
  bool hasOwnTools = false;
  bool needsExtraTools = false;

  // Colors (example, adjust with your theme)
  final cardColor = AppColors.black;
  final greetingColor = AppColors.primary; // color verde claro
  final verificationBoxColor = const Color(0xFFB6A5FF);
  final verificationTextColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    final userName = widget.userName;

    return Scaffold(
       appBar: AppBar(
        backgroundColor: AppColors.black,
        leading: Icon(Icons.arrow_back_ios_new, color: AppColors.primary),
        actions: [
          Icon(Icons.edit, color: AppColors.primary),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

                  
            // Header con avatar y saludo
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.transparent,
                      backgroundImage: NetworkImage(
                        "https://tse3.mm.bing.net/th/id/OIP.kN8tEO6_wPf1PMEofLrdTgHaGh?cb=thfvnext&rs=1&pid=ImgDetMain&o=7&rm=3",
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: commonText(
                        'hello_name'.trParams({'name': userName}),
                        size: 24,
                        color: greetingColor,
                        isBold: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
      
                  commonTextfield(
                    'Select category'.tr,
                    categoryController,
                    fillColor: Colors.transparent,
                  ),

                  const SizedBox(height: 16),

    
                  commonTextfield(
                    'Enter service name'.tr,
                    serviceNameController,
                    fillColor: Colors.transparent,
                  ),

                  const SizedBox(height: 16),

        
                  commonTextfield(
                    'Describe your service briefly'.tr,
                    serviceDescriptionController,
                    maxLine: 3,
                    fillColor: Colors.transparent,
                  ),

                  const SizedBox(height: 16),

                  // Tiempo estimado hh:mm - hh:mm
                  commonText('Estimated Time'.tr, size: 14),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: commonTextfield(
                          'hh:mm'.tr,
                          timeStartController,
                          fillColor: Colors.transparent,
                        ),
                      ),
                      const SizedBox(width: 8),
                      commonText('-', size: 18, color: Colors.black),
                      const SizedBox(width: 8),
                      Expanded(
                        child: commonTextfield(
                          'hh:mm'.tr,
                          timeEndController,
                          fillColor: Colors.transparent,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Rango de precio por evento Min $ - Max $
                  commonText('Price Range per Event'.tr, size: 16),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: commonTextfield(
                          'Min'.tr,
                          priceMinController,
                          fillColor: Colors.transparent,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 8),
                      commonText('-', size: 18, color: Colors.black),
                      const SizedBox(width: 8),
                      Expanded(
                        child: commonTextfield(
                          'Max'.tr,
                          priceMaxController,
                          fillColor: Colors.transparent,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ¿Cuantas con herramientas propias?
             Row(
              children: [
                Expanded(
                  flex: 2,
                  child: commonText('Do you have your own tools to perform the service?'.tr, size: 16)),
                const SizedBox(height: 8),
                Expanded(
                  child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => hasOwnTools = true),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio<bool>(
                              value: true,
                              groupValue: hasOwnTools,
                              onChanged: (value) {
                                setState(() {
                                  hasOwnTools = value!;
                                });
                              },
                              activeColor: AppColors.primary,
                            ),
                            commonText('Yes'.tr),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => hasOwnTools = false),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio<bool>(
                              value: false,
                              groupValue: hasOwnTools,
                              onChanged: (value) {
                                setState(() {
                                  hasOwnTools = value!;
                                });
                              },
                              activeColor: AppColors.primary,
                            ),
                            commonText('No'.tr),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                ),

              ],
             ),

                  const SizedBox(height: 16),

                  // ¿Necesitas alguna herramienta o material extra?
                  commonText('Do you need any extra tools or material?'.tr, size: 14),
                  const SizedBox(height: 8),
                // TextField + Add button
                Row(
                  children: [
                    Expanded(
                      child: commonTextfield(
                        'Tool and/or Material'.tr,
                        extraToolsController,
                        fillColor: Colors.transparent,
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        final text = extraToolsController.text.trim();
                        if (text.isNotEmpty) {
                          setState(() {
                            extraToolsList.add(text);
                            extraToolsController.clear();
                          });
                        }
                      },
                      child: const Icon(Icons.add_box_outlined),
                    ),
                    const SizedBox(width: 16),
                  ],
                ),

                const SizedBox(height: 8),

                // Show added tools/materials as chips
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: extraToolsList.map((tool) {
                    return Chip(
                      label: Text(tool),
                      deleteIcon: const Icon(Icons.close),
                      onDeleted: () {
                        setState(() {
                          extraToolsList.remove(tool);
                        });
                      },
                    );
                  }).toList(),
                ),


                  const SizedBox(height: 16),

                  // Herramienta y/o material (textfield for details if needed)
                  if (needsExtraTools) ...[
                    commonText('Tool and/or Material'.tr, size: 16, isBold: true),
                    const SizedBox(height: 8),
                    commonTextfield(
                      'Specify extra tools or material'.tr,
                      extraToolsController,
                      fillColor: Colors.transparent,
                      maxLine: 2,
                    ),
                    const SizedBox(height: 16),
                  ],

           
UploadImageWidget(
  title: 'A picture is worth a thousand words!'.tr,
  subtitle: 'Share photos of your projects and highlight your work.'.tr,
  imageFile: beforeImage,
  onTap: () async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        beforeImage = picked;
      });
    }
  },
),

const SizedBox(height: 16),
commonText("Do you want to make a comparison of the before and after?".tr,size: 12),
SizedBox(height: 8,),

UploadImageWidget(
  title: 'Create a comparative slider!'.tr,
  subtitle: "Select the before and after image to generate it.".tr,
  imageFile: afterImage,
  onTap: () async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        afterImage = picked;
      });
    }
  },
),
                  const SizedBox(height: 16),

                  // TODO: Before & after image picker widget here

                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: commonButton(
                          'Publish Service'.tr,
                          onTap: () {
                            // TODO: Publish action
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: commonButton(
                          'Save Draft'.tr,
                          onTap: () {
                            // TODO: Save draft action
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
          ],
        ),
      ),
    );
  }
}


class UploadImageWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final Function() onTap;
  final XFile? imageFile; // You can show preview if you want

  const UploadImageWidget({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.imageFile,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
              image: imageFile != null
                  ? DecorationImage(
                      image: FileImage(
                        // Convert XFile to File for preview
                        File(imageFile!.path),
                      ),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: imageFile == null
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.file_upload_outlined,
                          size: 48,
                          color: Colors.grey.shade600,
                        ),
                           const SizedBox(height: 8),
        commonText(
          title,
          size: 16,
          textAlign: TextAlign.center,
        ),
           commonText(
          subtitle,
          size: 12,
          textAlign: TextAlign.center,
        ),
                      ],
                    ),
                  )
                : null,
          ),
        ),
     
      ],
    );
  }
}
