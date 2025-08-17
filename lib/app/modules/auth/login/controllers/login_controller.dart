import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../data/providers/api_provider.dart';
import '../../../../routes/app_pages.dart';
import '../../../../services/storage_service.dart';

class LoginController extends GetxController {
  final _provider = Get.find<APIProvider>();
  var isLoading = false.obs;

  void login({required String email, required String password}) async {
    try {
      final response = await _provider.login(email, password);
      // print("Response: ${response.statusCode}");
      if (response.statusCode == 200) {
        final responseData = response.data;
        String token = responseData['token'];
        Map<String, dynamic> user = responseData['user'];
        StorageService.write(key: 'user', value: jsonEncode(user));

        StorageService.write(key: 'token', value: token);
        Get.offAllNamed(Routes.MAIN);
      } else if (response.statusCode == 422) {
        Get.snackbar('Error', "Invalid email or password");
      } else {
        Get.snackbar('Error', 'Login failed. Please try again.');
      }
    } catch (e) {
      print(e);
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }
}
