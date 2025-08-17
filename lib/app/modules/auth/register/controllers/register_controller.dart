import 'package:faker/faker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/providers/api_provider.dart';

class RegisterController extends GetxController {
  final _provider = Get.find<APIProvider>();
  final TextEditingController  usernameController = TextEditingController();
  final  TextEditingController emailController = TextEditingController();
  final  TextEditingController passwordController = TextEditingController();
  final  TextEditingController confirmPassController = TextEditingController();
  final faker = Faker();
  final RxBool obscurePassword = true.obs;
  final RxBool obscureConfirmPassword = true.obs;

@override
  void onInit() {
    generateUser();
    super.onInit();
  }

  void generateUser (){
    usernameController.text = faker.person.name();
    emailController.text = faker.internet.email();
    passwordController.text = "12345678";
    confirmPassController.text = "12345678";
  }

  void register(
      {
        required String name,
        required String email,
        required String password,
        }) async {
    try {
      final response = await _provider.register(
          name: name,
          email: email, password: password);
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        // show success using get.dialog of getX
        Get.dialog(
            AlertDialog(
              title: const Text('Success'),
              content: const Text('Registration successful'),
              actions: [
                TextButton(
                  onPressed: () {
                    Get.back();
                    Get.back(result: {
                      'email': email,
                      'password': password,
                    });
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
            barrierDismissible: false);
      } else if (response.statusCode == 422) {
        final message = response.data['message'];
        Get.snackbar('Error', message);
      } else {
        Get.snackbar('Error', 'Registration failed. Please try again.');
      }
    } catch (e) {
      print(e);
      Get.snackbar('Error', e.toString());
    }
  }
  void togglePasswordVisibility() => obscurePassword.toggle();

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }
}
