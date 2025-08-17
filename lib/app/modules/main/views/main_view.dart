import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/helper_functions.dart';
import '../../../routes/app_pages.dart';
import '../controllers/main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: Navigator(
        key: Get.nestedKey(1),
        initialRoute: Routes.PRODUCT,
        onGenerateRoute: controller.onGenerateRoute,
      ),
      bottomNavigationBar: Obx(() => ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: NavigationBar(
          height: 80,
          elevation: 0,
          selectedIndex: controller.currentIndex.value,
          backgroundColor: Colors.transparent,
          indicatorColor: dark ? ExColors.white.withOpacity(0.1) : ExColors.grey,
          onDestinationSelected: controller.changePage,
          destinations: const [
            NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
            NavigationDestination(icon: Icon(Iconsax.search_normal), label: 'Search'),
            NavigationDestination(
              icon: Icon(Iconsax.heart),
              label: 'Favorite',
            ),
            NavigationDestination(
              icon: Icon(Iconsax.profile_circle4),
              label: 'Settings',
            ),
          ],
        ),
      )),
    );
  }
}