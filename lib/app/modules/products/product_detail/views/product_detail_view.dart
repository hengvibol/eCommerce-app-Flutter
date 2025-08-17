import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mini_ecommerce/app/data/models/product.res.model.dart';
import 'package:mini_ecommerce/app/modules/products/product/controllers/product_controller.dart';
import 'package:mini_ecommerce/app/routes/app_pages.dart';
import 'package:readmore/readmore.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/helper_functions.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../widgets/appbar.dart';
import '../../../../widgets/curved_edges_widget.dart';
import '../controllers/product_detail_controller.dart';



class ProductDetailView extends GetView<ProductDetailController> {
  const ProductDetailView({super.key,required this.product});
  final Products product;
  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    final ProductController productController = Get.find<ProductController>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ExCurvedEdgeWidget(
              child: Container(
                color: dark ? ExColors.darkerGrey : ExColors.light,
                child: Stack(
                  children: [
                    // Main Image----------------
                    SizedBox(
                      height: 400,
                      child: Padding(
                        padding: const EdgeInsets.all(
                          ExSizes.productImageRadius * 2,
                        ),
                        child: Center(
                          child: Hero(
                            tag: product.image ?? '',
                            child: CachedNetworkImage(
                              imageUrl: product.image ?? '',
                              placeholder:
                                  (context, url) => Center(
                                child: CircularProgressIndicator(),
                              ),
                              errorWidget:
                                  (context, url, error) => Icon(Icons.error),
                            ),
                          ),
                        ),
                      ),
                    ),

                    //   AppBar--------------
                    ExAppBar(
                      showBackArrow: true,
                      actions: [
                        IconButton(
                          icon: Icon(Iconsax.heart5,color: Colors.red,),
                          onPressed: (){},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            //   Product Detail---------------
            Padding(
              padding: const EdgeInsets.only(
                left: ExSizes.defaultSpace,
                bottom: ExSizes.defaultSpace,
                right: ExSizes.defaultSpace,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Rating------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Iconsax.star5, color: Colors.amber),
                          SizedBox(width: ExSizes.defaultSpace / 2),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '4.9',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                TextSpan(text: '(230)'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: ExSizes.spaceBtwItems / 1.5),
                  //   Title---------
                  // Product Title
                  Text(
                    product.name ?? '',
                    style: Theme.of(context).textTheme.headlineSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: ExSizes.spaceBtwItems),
                  // Description
                  Text("Description",style: TextStyle(color: dark ? Colors.white : Colors.black,fontSize: 18,fontWeight: FontWeight.bold),),
                  const SizedBox(height: 16.0),
                  ReadMoreText(
                    product.description ??
                        '',
                    trimLines: 3,
                    style: TextStyle(color: dark ? Colors.grey[600] : Colors.black87,fontSize: 12),
                    trimMode: TrimMode.Line,
                    trimCollapsedText: ' Show more',
                    trimExpandedText: ' Less',
                    moreStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Colors.green,
                    ),
                    lessStyle: const TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                    ),
                  ),
                  const Divider(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: ExSizes.defaultSpace,
          vertical: ExSizes.defaultSpace / 2,
        ),
        decoration: BoxDecoration(
          color: dark ? ExColors.darkerGrey : ExColors.light,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(ExSizes.cardRadiusLg),
            topRight: Radius.circular(ExSizes.cardRadiusLg),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              "\$${product.price!.toStringAsFixed(2)}",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(width: 40.0),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: ElevatedButton(
                  onPressed: () {
                    productController.addToCart(product);
                    Get.offAndToNamed(Routes.CART);
                  } ,
                  child: Text('Add To Cart'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
