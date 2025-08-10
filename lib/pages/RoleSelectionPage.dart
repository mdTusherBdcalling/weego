import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class RoleSelectionPage extends StatefulWidget {
  const RoleSelectionPage({super.key});

  @override
  State<RoleSelectionPage> createState() => _RoleSelectionPageState();
}

class _RoleSelectionPageState extends State<RoleSelectionPage> {
  String? selectedRole;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
     appBar: authAppBar('What is your role?'.tr),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              roleCard(
                imagePath: 'assest/image/Service provider.png',
                label: 'Service provider'.tr,
                isSelected: selectedRole == 'prestador',
                onTap: () => setState(() => selectedRole = 'prestador'),
              ),

              roleCard(
                imagePath: 'assest/image/contracting party.png',
                label: 'Contracting party'.tr,
                isSelected: selectedRole == 'contratante',
                onTap: () => setState(() => selectedRole = 'contratante'),
              ),

              const SizedBox(height: 30),
          
            ],
          ),
        ),
      ),
    );
  }

  Widget roleCard({
    required String imagePath,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CommonImage(imagePath: imagePath, isAsset: true, height: 160),
          const SizedBox(height: 12),
          commonText(
            label,
            color: isSelected ? AppColors.white : Colors.grey[400]!,
            fontWeight: FontWeight.bold,
            size: 16,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
