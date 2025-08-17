import 'package:get/get.dart';
import 'package:mini_ecommerce/app/modules/products/cart/controllers/cart_controller.dart';
import 'package:mini_ecommerce/app/modules/products/product/controllers/product_controller.dart';





class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(
      () => ProductController(),
    );
    Get.lazyPut<CartController>(
          () => CartController(),
    );
  }
}
