import 'package:get/get.dart';
import 'package:mini_ecommerce/app/modules/products/cart/controllers/cart_controller.dart';

import '../controllers/product_search_controller.dart';



class ProductSearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductSearchController>(
      () => ProductSearchController(),
    );
    Get.lazyPut<CartController>(
          () => CartController(),
    );
  }
}
