import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mini_ecommerce/app/global_binding/api_binding.dart';
import 'package:mini_ecommerce/utils/theme/theme.dart';

import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ExAppTheme.lightTheme,
      darkTheme: ExAppTheme.darkTheme,
      initialBinding: APIBinding(),
    ),
  );
}
