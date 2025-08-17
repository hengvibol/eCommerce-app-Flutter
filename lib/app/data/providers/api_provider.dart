
import 'package:dio/dio.dart';
import '../../../utils/constants/helper_functions.dart';
import '../../services/storage_service.dart';
import '../models/poster.res.model.dart';
import '../models/request/address.request.dart';

class APIProvider {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: kBaseURL,
      contentType: 'application/json',
      responseType: ResponseType.json,
      validateStatus: (status){
        return status! < 500;
      }
    )
  );


  // Login
  Future<Response> login(String email, String password) async {
    try {
      return await dio.post(
        '/login',
        data: {
          'email': email,
          'password': password,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          followRedirects: false,
          // will not throw errors
          validateStatus: (status) => true,
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

//   Register
  Future<Response> register(
      {required String email,
        required String password,
        required String name}) async {
    try {
      print("${kBaseURL}/register");

      return await dio.post(
        '/register',
        data: {
          'email': email,
          'password': password,
          'name': name,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          contentType: 'application/json',
          followRedirects: false,
          // will not throw errors
          validateStatus: (status) => true,
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
  Future<Response> logout() async {
    try {
      return await dio.post('/logout');
    } catch (e) {
      rethrow;
    }
  }


  Future<Response> getProducts() async {
    try {
      return await dio.get('/products');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Poster> getPoster() async {
    try {
      final response = await dio.get('/posters');
      return Poster.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getProductsByCategory(int categoryId) async {
    try {
      final response = await dio.get('/product-cate$categoryId');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> searchProduct(
      {String? search, double? minPrice, double? maxPrice}) async {
    try {
      final queryParameters = {
        if (search != null) 'name': search,
        if (minPrice != null) 'min_price': minPrice.toString(),
        if (maxPrice != null) 'max_price': maxPrice.toString(),
      };

      return await dio.get(
        '/product-search',
        queryParameters: queryParameters,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  // Add to cart
  Future<Response> addToCart(
      {required int productId, required int quantity}) async {
    try {
      return await dio.post(
        '/cart',
        data: {
          'product_id': productId,
          'quantity': quantity,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization':
            'Bearer ${await StorageService.read(key: 'token')}',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  //  Get Product Cart
  Future<Response> getProductCart() async {
    try {
      return await dio.get(
        '/view-cart',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization':
              'Bearer ${await StorageService.read(key: 'token')}',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
  // Remove product from cart
  Future<Response> removeFromCart({required int productId}) async {
    try {
      return await dio.delete(
        '/remove-cart-item/$productId',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization':
            'Bearer ${await StorageService.read(key: 'token')}',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  // Update quantity cart Item
  Future<Response> updateCartItem({required String itemId,
    required int quantity,
  }) async {
    try {
      return await dio.put(
        '/update-cart-item/$itemId',
        data: {'quantity': quantity},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization':
            'Bearer ${await StorageService.read(key: 'token')}',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  // Get Addresses
  Future<Response> getAddress() async {
    try {
      return await dio.get(
        '/addresses',
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Authorization':
            'Bearer ${await StorageService.read(key: 'token')}',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
  // Add Address
  Future<Response> addAddress({required AddressRequest address}) async {
    try {
      print("json : ${address.toJson()}");
      return await dio.post(
        '/address',
        data: address.toJson(),
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Authorization':
            'Bearer ${await StorageService.read(key: 'token')}',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  // Edit Address
  Future<Response> editAddress({required AddressRequest address}) async {
    try {
      return await dio.put(
        '/address/',
        data: address.toJson(),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization':
            'Bearer ${await StorageService.read(key: 'token')}',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
  // Delete Address
  Future<Response> deleteAddress({required int addressId}) async {
    try {
      return await dio.delete(
        '/address/delete/$addressId',
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Authorization':
            'Bearer ${await StorageService.read(key: 'token')}',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
  // Checkout
  Future<Response> checkout(int shippingAddressId) async {
    try {
      return await dio.post(
        '/orders/checkout',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization':
            'Bearer ${await StorageService.read(key: 'token')}',
          },
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
  // Get Orders
  Future<Response> getOrders() async {
    try {
      return await dio.get(
        '/orders',
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Authorization':
            'Bearer ${await StorageService.read(key: 'token')}',
          },
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  String _handleError(DioException error) {
    if (error.response != null) {
      return 'Server error: ${error.response?.statusCode} - ${error.response?.data}';
    } else {
      return 'Network error: ${error.message}';
    }
  }


}