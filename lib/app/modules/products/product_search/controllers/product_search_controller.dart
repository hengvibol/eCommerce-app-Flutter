import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:mini_ecommerce/app/data/providers/api_provider.dart';
import '../../../../data/models/product.res.model.dart';
import 'package:flutter/material.dart';

import '../../product_detail/views/product_detail_view.dart';

class ProductSearchController extends GetxController {
  final _provider = Get.find<APIProvider>();

  final products = <Products>[].obs;
  final isSearch = false.obs;
  final isLoading = false.obs;
  final searchQuery = ''.obs;

  final TextEditingController searchController = TextEditingController();

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void searchProducts({String? search}) async {
    if (search == null || search.trim().isEmpty) {
      products.clear();
      isSearch.value = false;
      return;
    }

    try {
      isLoading.value = true;

      final response = await _provider.searchProduct(search: search.trim());

      if (response.statusCode == 200) {
        final json = response.data as Map<String, dynamic>;
        final List<dynamic> data = json['products'] ?? [];

        products.value = data.map((e) => Products.fromJson(e)).toList();
        isSearch.value = true;
      } else {
        Get.snackbar('Error', 'Failed to load products');
      }
    } on DioException catch (e) {
      Get.snackbar('Error', e.message ?? 'Unknown error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  void goToProductDetail (Products product){
    Get.to(()=>ProductDetailView(product: product));
  }
  void clearSearch() {
    searchController.clear();
    products.clear();
    isSearch.value = false;
  }
}
