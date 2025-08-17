import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/helper_functions.dart';
import '../../../../../utils/validators/validation.dart';
import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
   RegisterView({super.key});
  final  _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 56, right: 20, left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              "Discover Limitless Choices and Unmatched \nConvenience.",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  // Username
                  TextFormField(
                    controller: controller.usernameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Iconsax.user_add),
                      labelText: "name",
                    ),
                  ),
                  SizedBox(height: 20),
                  // Email
                  TextFormField(
                    controller: controller.emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!GetUtils.isEmail(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Iconsax.direct),
                      labelText: "Email",
                    ),
                  ),
                  SizedBox(height: 20),
                  // Password
                  Obx(()=>TextFormField(
                    controller: controller.passwordController,
                    obscureText: controller.obscurePassword.value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      }
                      return null;
                    },
                    decoration:  InputDecoration(
                      prefixIcon: Icon(Iconsax.password_check),
                      labelText: "Password",
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.obscurePassword.value
                              ? Iconsax.eye_slash
                              : Iconsax.eye,
                        ),
                        onPressed: controller.togglePasswordVisibility,
                      ),
                    ),
                  ),),

                  SizedBox(height: 20),
                  Obx(()=>TextFormField(
                    controller: controller.confirmPassController,
                    validator: (value) {
                      if (value != controller.passwordController.text) {
                        return 'Passwords do not match';
                      }
                      if (value == null || value.isEmpty) {
                        return 'Please enter a confirm password';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.password_check),
                      labelText: "Confirm Password",
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.obscureConfirmPassword.value
                              ? Iconsax.eye_slash
                              : Iconsax.eye,
                        ),
                        onPressed: controller.toggleConfirmPasswordVisibility,
                      ),
                    ),
                    obscureText: controller.obscureConfirmPassword.value,
                  ),),

                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if(_formKey.currentState!.validate()){
                          final name = controller.usernameController.text;
                          final email = controller.emailController.text;
                          final pass = controller.passwordController.text;
                          controller.register(name: name, email: email, password: pass);
                        }
                      },
                      child: Text("Create Account"),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed : () => Get.back(),
                      child: Text("Login"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
