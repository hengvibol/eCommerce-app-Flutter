import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mini_ecommerce/app/routes/app_pages.dart';

import '../../../../../utils/constants/helper_functions.dart';
import '../controllers/cart_controller.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.carts.value == null ||
            controller.carts.value.cart?.items == null ||
            controller.carts.value.cart!.items!.isEmpty) {
          return const Center(
            child: SizedBox(child: Column(
              children: [
                Image(image: AssetImage('assets/images/nocart.png')),
                Text('Your cart is empty'),
              ],
            )),
          );
        }

        final cart = controller.carts.value.cart!;
        final summary = controller.carts.value.summary;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cart.items!.length,
                  itemBuilder: (context, index) {
                    final item = cart.items![index];
                    return Container(
                      width: double.infinity,
                      height: 80,
                      margin: const EdgeInsets.symmetric(vertical: 5.0),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 80,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.network(
                                item.product!.image ?? '',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(  // Added Expanded here
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(  // Constrained width
                                      width: MediaQuery.of(context).size.width * 0.4,
                                      child: Text(
                                        item.product!.name ?? '',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: dark ? Colors.white : Colors.black87,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 2,
                                      ),
                                    ),
                                    IconButton(
                                      constraints: const BoxConstraints(),  // Remove default constraints
                                      padding: EdgeInsets.zero,
                                      onPressed: () => controller.removeItem(item),
                                      icon: const Icon(Icons.close, size: 16, color: Colors.grey),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$${item.product!.price?.toStringAsFixed(2) ?? ''}",
                                      style: TextStyle(
                                        color: dark ? Colors.white : Colors.black,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(color: Colors.grey),
                                          ),
                                          child: IconButton(
                                            padding: EdgeInsets.zero,
                                            onPressed: () => controller.updateQuantity(item,false),
                                            icon: Icon(Icons.remove, size: 12, color: dark ? Colors.white : Colors.black87),
                                          ),
                                        ),
                                        const SizedBox(width: 8.0),
                                        Text(
                                          "${item.quantity}",
                                          style: TextStyle(
                                            color: dark ? Colors.white : Colors.black,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(width: 8.0),
                                        Container(
                                          width: 25,
                                          height: 25,
                                          decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(color: Colors.green),
                                          ),
                                          child: IconButton(
                                            padding: EdgeInsets.zero,
                                            onPressed: () => controller.updateQuantity(item,true),
                                            icon: const Icon(Icons.add, size: 12, color: Colors.green),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10.0,top: 10.0),
                  child: ElevatedButton(
                      onPressed: () {
                        Get.toNamed(Routes.CHECKOUT);
                      },
                      child:  Text('Checkout for \$${summary?.subtotal?.toStringAsFixed(2) ?? '0.00'}',)
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
