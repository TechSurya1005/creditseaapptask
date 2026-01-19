import 'package:creaditsea/app/constants/AppTexts.dart';
import 'package:creaditsea/app/theme/themController.dart';
import 'package:creaditsea/app/theme/theme.dart';
import 'package:creaditsea/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'app/routes/AppGoRouter.dart';
import 'core/di/service_locator.dart';

void main() async {
  await bootstrap();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = sl<ThemeController>();

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetBuilder<ThemeController>(
          init: themeController,
          builder: (controller) {
            return MaterialApp.router(
              routerConfig: AppGoRouter.router,
              title: AppText.appName,
              debugShowCheckedModeBanner: false,
              theme: MyTheme.lightTheme(context),
              darkTheme: MyTheme.darkTheme(context),
              themeMode: controller.isDark ? ThemeMode.dark : ThemeMode.light,
            );
          },
        );
      },
    );
  }
}
