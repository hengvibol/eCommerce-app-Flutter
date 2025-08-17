import 'package:get/get.dart';
import 'package:mini_ecommerce/app/data/providers/api_provider.dart';

import '../../../../data/models/address.res.model.dart';

class AddressesController extends GetxController {
  final _api = Get.find<APIProvider>();
  RxList<AddressData> addresses = <AddressData>[].obs;
  RxBool isLoading = false.obs;

  @override
  onInit() {
    super.onInit();
    getAddress();
  }

  Future<void> getAddress() async {
    try {
      isLoading.value = true;
      final response = await _api.getAddress();
      print("Date : ${response.data}");
      if(response.statusCode == 200) {
        addresses.value = (response.data['data'] as List).map((e) => AddressData.fromJson(e)).toList();
      }
      else{
        Get.snackbar('Error', 'Failed to get address');
      }

    } catch (e) {
      print(e);
    }
    finally{
      isLoading.value = false;
    }
  }
  Future<void> deleteAddress(int id) async {
    try {
      isLoading.value = true;
      final response = await _api.deleteAddress(addressId: id);
      if(response.statusCode == 200) {
        addresses.removeWhere((element) => element.id == id);
      }
      else{
        Get.snackbar('Error', 'Failed to delete address');
      }

    } catch (e) {
      print(e);
    }
    finally{
      isLoading.value = false;
    }
  }
}
