import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mini_ecommerce/app/routes/app_pages.dart';

import '../../../../../utils/constants/helper_functions.dart';
import '../../../../../utils/constants/sizes.dart';
import '../controllers/checkout_controller.dart';

class CheckoutView extends GetView<CheckoutController> {
  const CheckoutView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CheckoutView'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:
          const EdgeInsets.only(
            top: ExSizes.appBarHeight,
            left: ExSizes.defaultSpace,
            right: ExSizes.defaultSpace,
            bottom: ExSizes.defaultSpace,
          ) *
              2,
          child: Column(
            children: [
              Image(
                image: AssetImage('assets/images/success.png'),
                width: ExHelperFunctions.screenWidth() * 0.6,
              ),
              SizedBox(height: ExSizes.spaceBtwSections),
              Text(
                'Payment Success!',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ExSizes.spaceBtwSections),
              Text(
                'Your Item will be shopped soon!',
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ExSizes.spaceBtwSections),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {

                  },
                  child: Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
