import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mini_ecommerce/app/modules/settings/addresses/controllers/addresses_controller.dart';
import 'package:mini_ecommerce/app/modules/settings/edit_address/bindings/edit_address_binding.dart';
import 'package:mini_ecommerce/app/modules/settings/add_address/bindings/add_address_binding.dart';
import 'package:mini_ecommerce/app/modules/settings/add_address/views/add_address_view.dart';
import 'package:mini_ecommerce/app/modules/settings/addresses/bindings/addresses_binding.dart';
import 'package:mini_ecommerce/app/modules/settings/addresses/views/addresses_view.dart';
import 'package:mini_ecommerce/app/modules/settings/profile/bindings/profile_binding.dart';
import 'package:mini_ecommerce/app/modules/settings/profile/views/profile_view.dart';

import '../../../routes/app_pages.dart';
import '../../products/cart/bindings/cart_binding.dart';
import '../../products/cart/views/cart_view.dart';
import '../../products/product/bindings/product_binding.dart';
import '../../products/product/views/product_view.dart';
import '../../products/product_search/bindings/product_search_binding.dart';
import '../../products/product_search/views/product_search_view.dart';
import '../../settings/edit_address/views/edit_address_view.dart';
import '../../wishlist/bindings/wishlist_binding.dart';
import '../../wishlist/views/wishlist_view.dart';

class MainController extends GetxController {
  final currentIndex = 0.obs;
  final pages = <String>[
    Routes.PRODUCT,
    Routes.PRODUCT_SEARCH,
    Routes.WISHLIST,
    Routes.PROFILE,
  ];

  void changePage(int index) {
    if (currentIndex.value == index) return;
    currentIndex.value = index;
    Get.offAndToNamed(pages[index], id: 1);
  }

  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.PRODUCT:
        return GetPageRoute(
          settings: settings,
          page: () => ProductView(),
          binding: ProductBinding(),
        );
      case Routes.CART:
        return GetPageRoute(
          settings: settings,
          page: () => CartView(),
          binding: CartBinding(),
        );
      case Routes.WISHLIST:
        return GetPageRoute(
          settings: settings,
          page: () => WishlistView(),
          binding: WishlistBinding(),
        );
      case Routes.PRODUCT_SEARCH:
        return GetPageRoute(
          settings: settings,
          page: () => ProductSearchView(),
          binding: ProductSearchBinding(),
        );
      case Routes.PROFILE:
        return GetPageRoute(
          settings: settings,
          page: () => ProfileView(),
          binding: ProfileBinding(),
        );
      case Routes.ADDRESSES:
        return GetPageRoute(
          settings: settings,
          page: () => AddressesView(),
          binding: AddressesBinding(),
        );
      case Routes.ADD_ADDRESS:
        return GetPageRoute(
          settings: settings,
          page: () => AddAddressView(),
          binding: AddAddressBinding(),
        );
      // case Routes.EDIT_ADDRESS:
      //   return GetPageRoute(
      //     settings: settings,
      //     page: () => EditAddressView(),
      //     binding: EditAddressBinding(),
      //   );
      default:
        return GetPageRoute(
          settings: settings,
          page: () => ProductView(),
          binding: ProductBinding(),
        );
    }
  }
}