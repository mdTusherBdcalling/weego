import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/pages/Prestador/home_0_page.dart';

import 'package:weego/pages/Prestador/service_profile_home_page.dart';
import 'package:weego/translations/app_translations.dart';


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
      home: Home0Page(),
    );
  }
  
}
