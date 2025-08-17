import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:mini_ecommerce/app/data/providers/api_provider.dart';

import '../../../../data/models/request/address.request.dart';


class AddAddressController extends GetxController {
  final _api = Get.find<APIProvider>();

  //loading
  RxBool isLoading = false.obs;

  //TODO: Implement AddAddressController

  //save address
  Future<void> saveAddress(AddressRequest address) async {
    try {
      isLoading.value = true;
      final response = await _api.addAddress(address: address);
      if (response.statusCode == 200) {
        Get.back(result: true);
      } else {
        Get.snackbar('Error', 'Failed to save address');
      }
    } on DioException catch (e) {
      //check if the error is due to validation
      if (e.response!.statusCode == 422) {
        Get.snackbar('Error', 'Validation error');
      } else {
        Get.snackbar('Error', e.response!.data['message']);
        print(e.response!.data);
      }
    } finally {
      isLoading.value = false;
    }

  }
}
