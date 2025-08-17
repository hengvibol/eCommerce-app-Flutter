import 'package:get/get.dart';
import 'package:mini_ecommerce/app/modules/settings/profile/controllers/profile_controller.dart';


class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(
      () => ProfileController(),
    );
  }
}
