import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mini_ecommerce/app/modules/products/product_detail/views/product_detail_view.dart';
import 'package:mini_ecommerce/app/routes/app_pages.dart';
import '../../../../data/models/poster.res.model.dart';
import '../../../../data/models/product.res.model.dart';
import '../../../../data/providers/api_provider.dart';
import '../../cart/controllers/cart_controller.dart';

class ProductController extends GetxController {
  final _apiProvider = Get.find<APIProvider>();
  final CartController cartController = Get.find<CartController>();
  final isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  Rx products = Product().obs;
  final posters = <PosterData>[].obs;
  final carouselCurrentIndex = 0.obs;
  final  selectedCategoryIndex = 0.obs;

  @override
  void onInit() {
    fetchProducts();
    fetchPosters();
    super.onInit();
  }
  void updatePageIndicator(index) {
    carouselCurrentIndex.value = index;
  }

  void fetchProducts() async {
    errorMessage.value = '';
    isLoading.value = true;
    try {
      final response = await _apiProvider.getProducts();
      if (response.statusCode == 200 && response.data != null) {
        products.value = Product.fromJson(response.data);
        print("Product ${response.data}");
      } else if (response.statusCode == 404) {
        products.value = Product();
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load products: ${e.toString()}');
      rethrow;
    } finally {
      isLoading(false);
    }
  }

  void fetchPosters() async {
    errorMessage.value = '';
    isLoading.value = true;
    try {
      final response = await _apiProvider.getPoster();
      posters.value = response.data ?? [];
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Failed to load posters: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void addToCart(Products product) async {
    try {
      isLoading.value = true;
      final response = await _apiProvider.addToCart(
        productId: product.id!,
        quantity: 1,
      );

      if (response.statusCode == 200) {
        // Refresh cart items
        cartController.fetchCart();
        // if (!Get.isSnackbarOpen) {
        //   Get.snackbar(
        //     'Success',
        //     'Product added to cart',
        //     snackPosition: SnackPosition.TOP,
        //     duration: const Duration(seconds: 1),
        //     backgroundColor: Colors.green,
        //     colorText: Colors.white,
        //   );
        // }
      } else if (response.statusCode == 401) {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Login Required',
            'Please login to add items to cart',
            snackPosition: SnackPosition.TOP,
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.orange,
            colorText: Colors.white,
          );
          Get.toNamed(Routes.LOGIN);
        }
      } else {
        if (!Get.isSnackbarOpen) {
          Get.snackbar(
            'Error',
            'Failed to add product to cart',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      if (!Get.isSnackbarOpen) {
        Get.snackbar(
          'Error',
          'An error occurred: ${e.toString()}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
      debugPrint('Add to cart error: $e');
    } finally {
      isLoading.value = false;
    }
  }


  void goToProductDetail (Products product){
    Get.to(()=>ProductDetailView(product: product));
  }
}
