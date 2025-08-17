import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mini_ecommerce/app/routes/app_pages.dart';
import '../../../../../utils/constants/helper_functions.dart';

import '../../cart/controllers/cart_controller.dart';
import '../controllers/product_controller.dart';

class ProductView extends GetView<ProductController> {
  const ProductView({super.key});
  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("eCom",style: Theme.of(context).textTheme.titleLarge,),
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
              ),
              SizedBox(height: 20.0,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: "Search",
                          hintStyle: Theme.of(context).textTheme.bodySmall!.apply(color: Colors.grey),
                          suffixIcon: IconButton(
                            icon: Icon(Icons.search),
                            onPressed: (){},
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          contentPadding: EdgeInsets.all(10),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 25,),
              Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }
                if (controller.errorMessage.value.isNotEmpty) {
                  return Center(child: Text('Error: ${controller.errorMessage.value}'));
                }
                if (controller.products.value.featuredProducts == null || controller.products.value.featuredProducts!.isEmpty) {
                  return Center(child: Text("No featured products found."));
                }
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: CarouselSlider(
                    options: CarouselOptions(
                      viewportFraction: 1,
                      height: 150,
                      autoPlay: true,
                    ),
                    items: controller.products.value.featuredProducts!
                        .map<Widget>((product) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: double.infinity,
                                margin: EdgeInsets.only(left: 10),
                                height: 150,
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 200,
                                          child: Text(
                                            product.name ?? "",
                                            maxLines: 2,
                                            style: TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Container(
                                          width: 120,
                                          height: 40,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: TextButton(
                                            onPressed: () {},
                                            child: Text(
                                              "SHOP NOW",
                                              style: TextStyle(color: Colors.green),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                bottom: 0,
                                child: Image.network(
                                  product.image ?? "",
                                  height: 100,
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }).toList(),
                  ),
                );
              }),
              //   Categories
              SizedBox(height: 20,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text('Categories',style: Theme.of(context).textTheme.titleLarge,),
                  ),
                  SizedBox(height: 20,),
                  Obx(() {
                    if (controller.products.value.categories == null) {
                      return const SizedBox();
                    }
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.05,
                      width: double.infinity,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.products.value.categories!.length,
                        itemBuilder: (context, index) {
                          final category = controller.products.value.categories![index];
                          return Obx(() => GestureDetector(
                            onTap: () {
                              controller.selectedCategoryIndex.value = index;
                            },
                            child: Container(
                              margin: EdgeInsets.only(left: 20),
                              decoration: BoxDecoration(
                                  color: index == controller.selectedCategoryIndex.value
                                      ? Colors.green
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.black12)
                              ),
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    category.name ?? "",
                                    style: Theme.of(context).textTheme.bodyMedium!.apply(
                                        color: index == controller.selectedCategoryIndex.value
                                            ? Colors.white
                                            : Colors.black
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ));
                        },
                      ),
                    );
                  })
                ],
              ),
              SizedBox(height: 20,),

              Obx((){
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (controller.errorMessage.value.isNotEmpty) {
                  return Center(child: Text('Error: ${controller.errorMessage.value}'));
                }
                if (controller.products.value.categories == null ||
                    controller.products.value.categories!.isEmpty) {
                  return const Center(child: Text('No categories available'));
                }

                final selectedCategory = controller.products.value.categories![controller.selectedCategoryIndex.value];
                final products = selectedCategory.products ?? [];

                if (products.isEmpty) {
                  return const Center(child: Text('No products in this category'));
                }

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GridView.builder(
                        shrinkWrap: true,
                        itemCount: products.length,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          mainAxisExtent: 260,
                        ),
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return GestureDetector(
                            onTap: ()=> controller.goToProductDetail(product),
                            child: Container(
                              height: 288,
                              width: 150,
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: double.infinity,
                                    height: 130,
                                    decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(20)
                                    ),
                                    child: Hero(
                                      tag: product.image,
                                        child: Image.network(product.image ?? "")),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(product.name,style: TextStyle(fontSize: 12,color: dark ? Colors.white60 : Colors.grey[800],fontWeight: FontWeight.w600),maxLines: 1,),
                                        SizedBox(height: 5,),
                                        Text(product.description,style: TextStyle(fontSize: 10,color: Colors.grey[600],fontWeight: FontWeight.w600),maxLines: 2,),
                                        SizedBox(height: 5,),
                                        Row(
                                          children: [
                                            Icon(Iconsax.star5, color: Colors.amber,size: 18,),
                                            SizedBox(width: 5,),
                                            Text('4.9',style: TextStyle(fontSize: 12,color: dark ?Colors.white : Colors.black,fontWeight: FontWeight.w600),)
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("\$${product.price?.toStringAsFixed(2) ?? '0.00'}",style: TextStyle(fontSize: 18,color: dark ? Colors.white : Colors.black87,fontWeight: FontWeight.bold),overflow: TextOverflow.ellipsis,maxLines: 1,),
                                            Container(
                                              decoration: BoxDecoration(
                                                  color: Colors.green,
                                                  borderRadius: BorderRadius.only(
                                                      bottomRight: Radius.circular(12),
                                                      topLeft: Radius.circular(12)
                                                  )
                                              ),
                                              child: IconButton(
                                                style: IconButton.styleFrom(
                                                  padding: EdgeInsets.zero,
                                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                                ),
                                                onPressed: () {
                                                  controller.addToCart(product);
                                                },
                                                icon: Icon(
                                                  Icons.add,
                                                  color: Colors.white,
                                                  size: 26,
                                                ),
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                            
                                ],
                              ),
                            ),
                          );
                        },)
                    ],
                  ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}
