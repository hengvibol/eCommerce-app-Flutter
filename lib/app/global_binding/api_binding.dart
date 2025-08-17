import 'package:get/get.dart';
import 'package:mini_ecommerce/app/data/providers/api_provider.dart';

class APIBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(APIProvider(),permanent: true);
  }

}