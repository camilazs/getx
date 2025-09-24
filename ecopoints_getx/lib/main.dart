import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/app_pages.dart';
import 'app/app_binding.dart';
import 'app/modules/settings/settings_controller.dart'; // 👈 importa el ThemeController

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const EcoPointsApp());
}

class EcoPointsApp extends StatelessWidget {
  const EcoPointsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.put(ThemeController()); // 👈 inyectamos ThemeController

    return Obx(
      () => GetMaterialApp(
        title: 'EcoPoints',
        debugShowCheckedModeBanner: false,
        getPages: AppPages.routes,
        initialRoute: '/',
        initialBinding: AppBinding(),
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.green,
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.green,
          brightness: Brightness.dark,
        ),
        themeMode: theme.mode.value, // 👈 ahora sí reacciona al switch
      ),
    );
  }
}
