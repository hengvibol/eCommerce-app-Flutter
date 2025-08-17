import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mini_ecommerce/app/routes/app_pages.dart';
import '../../../../../utils/constants/helper_functions.dart';
import '../controllers/login_controller.dart';



class LoginView extends GetView<LoginController> {
   LoginView({super.key});
   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
   final RxBool obscurePassword = true.obs;
   final RxBool rememberMe = false.obs;
  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      body : Padding(
        padding: const EdgeInsets.only(top: 56, right: 20, left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome back,",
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
                  // Email
                  TextFormField(
                    controller: emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email is required';
                      }
                      if (!value.isEmail) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Iconsax.direct),
                      labelText: "Email",
                    ),
                  ),
                  SizedBox(height: 20),
                  // Password
                  Obx(() => TextFormField(
                    controller: passwordController,
                    obscureText: obscurePassword.value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Iconsax.password_check),
                      labelText: "Password",
                      suffixIcon: IconButton(
                        icon: Icon(obscurePassword.value
                            ? Iconsax.eye_slash
                            : Iconsax.eye),
                        onPressed: () => obscurePassword.toggle(),
                      ),
                    ),
                  )),
                  SizedBox(height: 12),
                  //   Remember & Forget Password
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Remember
                      Obx(() => Row(
                        children: [
                          Checkbox(
                            value: rememberMe.value,
                            onChanged: (value) => rememberMe.value = value!,
                          ),
                          const Text("Remember me"),
                        ],
                      )),
                      // Forget Password
                      TextButton(
                        onPressed: () {},
                        child: const Text("Forget Password!"),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed:(){
                        if(_formKey.currentState!.validate()){
                          final email = emailController.text;
                          final pass = passwordController.text;
                          controller.login(email: email, password: pass);
                        }
                      },
                      child: Text("Login"),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed : () async {
                        final result = await Get.toNamed(Routes.REGISTER);
                        if(result != null){
                          emailController.text = result['email'];
                          passwordController.text = result['password'];
                        }
                      },
                      child: Text("Create account"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }
}
