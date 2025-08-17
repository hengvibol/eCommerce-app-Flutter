import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/view_all_product_controller.dart';



class ViewAllProductView extends GetView<ViewAllProductController> {
  const ViewAllProductView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ViewAllProductView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ViewAllProductView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
