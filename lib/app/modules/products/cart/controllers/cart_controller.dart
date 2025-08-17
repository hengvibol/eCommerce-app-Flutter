import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mini_ecommerce/app/data/models/cart.res.model.dart';
import '../../../../data/providers/api_provider.dart';
import '../../../../routes/app_pages.dart';

class CartController extends GetxController {

  final _apiProvider = Get.find<APIProvider>();
  final isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final Rx<CartResModel>  carts = Rx(CartResModel());
  final cartCount = 0.obs;

  @override
  void onInit() {
    fetchCart();
    super.onInit();
  }


  void fetchCart() async{
    try{
      isLoading.value = true;
      final response = await _apiProvider.getProductCart();
      print("Response Code : ${response.statusCode}");
      if(response.statusCode == 200){
        carts.value = CartResModel.fromJson(response.data);
        // Calculate total items count
        cartCount.value = carts.value.cart?.items?.fold(0, (sum, item) => sum! + (item.quantity ?? 0)) ?? 0;
      }else if(response.statusCode == 401){
        Get.snackbar(
          'Login Required',
          'Please login to get items from cart',
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
        Get.toNamed(Routes.LOGIN);
      } else{
        throw Exception('Failed to get product from cart: ${response.statusCode}');
      }
    }catch (e){
      print("error occurred: ${e.toString()}");
    }finally{
      isLoading.value = false;
    }
  }
  //   Remove product form cart
  void removeItem(Items? item) async {
    if (item == null || item.productId == null) {
      Get.snackbar(
        'Error',
        'Invalid product',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      final response = await _apiProvider.removeFromCart(productId: item.productId!);

      if (response.statusCode == 200) {
        carts.value.cart?.items?.removeWhere((i) => i.id == item.id);
        cartCount.value = carts.value.cart?.items?.fold(0, (sum, i) => sum! + (i.quantity ?? 0)) ?? 0;
      } else {
        throw Exception('Failed to remove product: ${response.statusCode}');
      }
    } catch (e) {
      print("error occurred: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  void updateQuantity(Items item, bool isIncrement) async {
    try {
      if (!isIncrement && (item.quantity ?? 0) <= 1) {
        return;
      }

      final newQuantity = isIncrement ? (item.quantity ?? 0) + 1 : (item.quantity ?? 0) - 1;
      final response = await _apiProvider.updateCartItem(
        itemId: item.id.toString(),
        quantity: newQuantity,
      );
      if (response.statusCode == 200) {
        fetchCart();
        cartCount.value = carts.value.summary?.count ?? 0;
      }else {
        throw Exception('Failed to update quantity: ${response.statusCode}');
      }
    } catch (e) {
      print("error occurred: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

}
