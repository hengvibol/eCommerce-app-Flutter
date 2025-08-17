import 'package:get/get.dart';
import 'package:mini_ecommerce/app/modules/settings/addresses/controllers/addresses_controller.dart';


class AddressesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddressesController>(
      () => AddressesController(),
    );
  }
}
