import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class PerfilServiciosScreen extends StatelessWidget {
  final String userName;

  final bool isVerified;
  const PerfilServiciosScreen({super.key, this.userName = 'Joaquín',this.isVerified=true});

  @override
  Widget build(BuildContext context) {
    final bgColor = Colors.white;
    final cardColor = AppColors.black;
    final greetingColor = AppColors.primary; // color verde claro
    final verificationBoxColor = Color(0xFFB6A5FF); // morado claro
    final verificationTextColor = Colors.white;
    final warningBoxColor = Color(0xFFFF6B6B);
    final profilePromptColor = AppColors.black;

    return Scaffold(
      backgroundColor: bgColor,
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

            // Caja de verificación
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: verificationBoxColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  commonText(
                    'not_verified'.trParams({'name': userName}),
                    size: 16,
                    color: verificationTextColor,
                    isBold: true,
                  ),
                  const SizedBox(height: 8),
                  commonText(
                    'verification_info'.tr,
                    size: 12,
                    color: verificationTextColor,
                    isBold: false,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        // Acción verificar ahora
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.verified,
                            color: Colors.white,
                            size: 18,
                          ),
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

            const SizedBox(height: 32),

            // Agregar servicio botón
            GestureDetector(
              onTap: () {
                // Acción agregar servicio
              },
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(12),
                    child: const Icon(
                      Icons.add,
                      size: 32,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 8),
                  commonText('add_service'.tr, size: 14, isBold: false),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Caja aviso servicios agregados
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              color: warningBoxColor.withOpacity(0.6),
              alignment: Alignment.center,
              child: commonText(
                'no_services_added'.tr,
                size: 14,
                color: Colors.black87,
                isBold: false,
              ),
            ),

            const SizedBox(height: 40),

            // Caja completar perfil
            const SizedBox(height: 20),
          ],
        ),
      ),
 
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: profilePromptColor,
          borderRadius: BorderRadius.circular(20),
        ),
        width: double.infinity,
        child: Stack(
          children: [
            isVerified
                ? Row(
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 16),
                          CommonImage(
                            imagePath: 'assest/image/compleate.png',
                            isAsset: true,
                            width: 80,
                          ),
                          const SizedBox(height: 16),
                          commonText(
                            'complete_profile_prompt'.tr,
                            size: 16,
                            color: Colors.lightGreenAccent.shade400,
                            isBold: false,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          commonButton(
                            'complete_now'.tr,
                                height: 40,
                        width: 180,
                            onTap: () {
                              // Acción completar perfil
                            },
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 16),
                      CommonImage(
                        imagePath: 'assest/image/error.png',
                        isAsset: true,
                        width: 80,
                      ),
                      const SizedBox(height: 16),
                      commonText(
                        'verification_required_title'.tr,
                        size: 18,
                        color: Colors.lightGreenAccent.shade400,
                        isBold: true,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      commonText(
                        'verification_required_desc'.tr,
                        size: 14,
                        color: Colors.lightGreenAccent.shade400,
                        isBold: false,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      commonButton(
                        'verify_me_now'.tr,
                        height: 40,
                        width: 180,
                        onTap: () {
                          // Acción para verificar
                        },
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
            Positioned(
              top: 0,
              right: 0,
              child: GestureDetector(
                onTap: () {
                  // Acción para cerrar la caja
                  // You may want to hide the bottomSheet or pop navigator
                },
                child: const Icon(Icons.close, color: Colors.lightGreenAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
