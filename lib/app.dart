import 'package:bible_app/controller_binder.dart';
import 'package:bible_app/routes/app_pages.dart';
import 'package:bible_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'views/screens/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'YVU Bible Fun',
      initialRoute: AppRoutes.splash,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialBinding: ControllersBinder(),
      home: const SplashScreen(),
      routingCallback: (routing) {
        print('🚀 ROUTE: ${routing?.current} <- ${routing?.previous}');
      },
    );
  }
}
