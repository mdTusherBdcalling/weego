import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/pages/Prestador/Schedule_page.dart';
import 'package:weego/pages/RoleSelectionPage.dart';
import 'package:weego/pages/confirmmation_page.dart';
import 'package:weego/pages/create_profile_page.dart';
import 'package:weego/pages/profile_service_page.dart';
import 'package:weego/pages/root_page.dart';
import 'package:weego/pages/tearms_and_policy.dart';
import 'package:weego/translations/app_translations.dart';
import 'package:weego/pages/start_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Weego',
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(), // our translations
      locale: const Locale('en', 'US'), // default language
      fallbackLocale: const Locale('en', 'US'),
      home: PerfilServiciosScreen(),
    );
  }
}
