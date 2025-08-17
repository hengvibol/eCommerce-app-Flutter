import 'package:get/get.dart';
import 'package:mini_ecommerce/app/modules/settings/edit_address/views/edit_address_view.dart';
import 'package:mini_ecommerce/app/modules/settings/profile/views/profile_view.dart';

import '../modules/auth/login/bindings/login_binding.dart';
import '../modules/auth/login/views/login_view.dart';
import '../modules/auth/register/bindings/register_binding.dart';
import '../modules/auth/register/views/register_view.dart';
import '../modules/settings/edit_address/bindings/edit_address_binding.dart';
import '../modules/main/bindings/main_binding.dart';
import '../modules/main/views/main_view.dart';
import '../modules/products/cart/bindings/cart_binding.dart';
import '../modules/products/cart/views/cart_view.dart';
import '../modules/products/checkout/bindings/checkout_binding.dart';
import '../modules/products/checkout/views/checkout_view.dart';
import '../modules/products/product/bindings/product_binding.dart';
import '../modules/products/product/views/product_view.dart';
import '../modules/products/product_search/bindings/product_search_binding.dart';
import '../modules/products/product_search/views/product_search_view.dart';
import '../modules/products/view_all_product/bindings/view_all_product_binding.dart';
import '../modules/products/view_all_product/views/view_all_product_view.dart';
import '../modules/settings/profile/bindings/profile_binding.dart';
import '../modules/settings/add_address/bindings/add_address_binding.dart';
import '../modules/settings/add_address/views/add_address_view.dart';
import '../modules/settings/addresses/bindings/addresses_binding.dart';
import '../modules/settings/addresses/views/addresses_view.dart';
import '../modules/wishlist/bindings/wishlist_binding.dart';
import '../modules/wishlist/views/wishlist_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  // static const INITIAL = Routes.LOGIN;
  static const INITIAL = Routes.MAIN;
  static final routes = [
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.MAIN,
      page: () => const MainView(),
      binding: MainBinding(),
    ),
    GetPage(
      name: _Paths.CART,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT,
      page: () => const ProductView(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: _Paths.CHECKOUT,
      page: () => const CheckoutView(),
      binding: CheckoutBinding(),
    ),
    // GetPage(
    //   name: _Paths.PRODUCT_DETAIL,
    //   page: () => const ProductDetailView(product: null,),
    //   binding: ProductDetailBinding(),
    // ),
    GetPage(
      name: _Paths.PRODUCT_SEARCH,
      page: () => ProductSearchView(),
      binding: ProductSearchBinding(),
    ),
    GetPage(
      name: _Paths.VIEW_ALL_PRODUCT,
      page: () => const ViewAllProductView(),
      binding: ViewAllProductBinding(),
    ),
    GetPage(
      name: _Paths.WISHLIST,
      page: () => const WishlistView(),
      binding: WishlistBinding(),
    ),
    GetPage(
      name: _Paths.ADDRESSES,
      page: () => const AddressesView(),
      binding: AddressesBinding(),
    ),
    GetPage(
      name: _Paths.ADD_ADDRESS,
      page: () => const AddAddressView(),
      binding: AddAddressBinding(),
    ),
    // GetPage(
    //   name: _Paths.EDIT_ADDRESS,
    //   page: () => const EditAddressView(),
    //   binding: EditAddressBinding(),
    // ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
  ];
}
