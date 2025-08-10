import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = AppColors.black;
    final textColor = AppColors.primary;
    final infoTextColor = Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: authAppBar('Confirmation'.tr, textColor: AppColors.primary),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonImage(
                imagePath: "assest/image/done.png",
                isAsset: true,
                width: 120,
              ),
              const SizedBox(height: 24),

              commonText(
                'Your service has been scheduled successfully!'.tr,
                size: 16,
                color: textColor,
                textAlign: TextAlign.center,
                isBold: false,
              ),

              const SizedBox(height: 24),

              Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    _infoRow('Provider'.tr, 'Joaquín López', infoTextColor),
                    const SizedBox(height: 8),
                    _infoRow('Service Date'.tr, '05/08/2025', infoTextColor),
                    const SizedBox(height: 8),
                    _infoRow('Service'.tr, 'Reparaciones menores', infoTextColor),
                    const SizedBox(height: 8),
                    _infoRow('Service ID'.tr, '240805-WG-9382', infoTextColor),
                  ],
                ),
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value, Color valueColor) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 14,
              fontFamily: "Archivo",
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              fontWeight: FontWeight.normal,
              color: valueColor,
              fontSize: 14,
              fontFamily: "Archivo",
            ),
          ),
        ],
      ),
    );
  }
}
