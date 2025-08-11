import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class contractingpartyRoleSelectionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.symmetric(horizontal: 32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                commonText("Welcome!".tr, size: 21, fontWeight: FontWeight.w500),
commonText(
  'Select the correct option'.tr,
  size: 16,
  textAlign: TextAlign.center,
),

                  const SizedBox(height: 24),
                  commonButton(
                      'Service Provider'.tr,
                    onTap: () {
                      // TODO: Handle Proveedor de servicios tap
                    },
                    width: double.infinity,
                    height: 48,
                  ),
                  const SizedBox(height: 16),
                  commonButton(
                    'Service Contractor'.tr,
                     color: AppColors.boarderButtonLight,
                     boarder: Border.all(width: 2,color: AppColors.primary,),
                    onTap: () {
                      // TODO: Handle Contratante de servicios tap
                    },
                    width: double.infinity,
                    height: 48,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: CommonImage(imagePath: "assest/image/bottom_logo.png",isAsset: true,width: 140,)
          ),
        ],
      ),
      backgroundColor: AppColors.black,
    );
  }
}
