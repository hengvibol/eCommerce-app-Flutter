import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../routes/app_pages.dart';
import '../../cart/controllers/cart_controller.dart';
import '../controllers/product_search_controller.dart';

class ProductSearchView extends GetView<ProductSearchController> {
  ProductSearchView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0,),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Search",style: Theme.of(context).textTheme.titleLarge,),
                  Obx(()=> Stack(
                    children: [
                      IconButton(onPressed: (){
                        Get.toNamed(Routes.CART,id: 1);
                      }, icon: Icon(Iconsax.shopping_bag)),
                      if (cartController.cartCount > 0)
                        Positioned(
                          right: 0,
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Center(child: Text(cartController.cartCount.toString(),style: TextStyle(color: Colors.white,fontSize: 10))),
                          ),
                        )
                    ],
                  ),)
                ],
              ),
              SizedBox(height: 20.0,),
              Obx(() => TextField(
                controller: controller.searchController,
                decoration: InputDecoration(
                  hintText: 'Search products',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon: controller.isSearch.value
                      ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: controller.clearSearch,
                  )
                      : null,
                ),
                onSubmitted: (value) => controller.searchProducts(search: value),
                onChanged: (value) {
                  if (value.isEmpty) {
                    controller.clearSearch();
                  }
                },
              )),
              const SizedBox(height: 16),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!controller.isSearch.value) {
                    return const Center(child: Text('Search for products...'));
                  }

                  if (controller.products.isEmpty) {
                    return const Center(child: Text('No products found'));
                  }

                  return ListView.builder(
                    itemCount: controller.products.length,
                    itemBuilder: (context, index) {
                      final product = controller.products[index];
                      return Card(
                        margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          leading: product.image != null
                              ? Image.network(
                            product.image!,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image),
                          )
                              : const Icon(Icons.image),
                          title: Text(product.name ?? 'No name'),
                          subtitle: Text(
                              '\$${product.price?.toStringAsFixed(2) ?? '0.00'}'),
                          onTap: () {
                            controller.goToProductDetail(product);
                          },
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
