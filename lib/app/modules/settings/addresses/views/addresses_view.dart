import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mini_ecommerce/app/modules/settings/addresses/controllers/addresses_controller.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../../../../utils/constants/helper_functions.dart';
import '../../../../routes/app_pages.dart';
import '../../edit_address/views/edit_address_view.dart';


class AddressesView extends GetView<AddressesController> {
  const AddressesView({super.key});
  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Address'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if (controller.addresses.isEmpty) {
          return Center(
            child: Text('No address found'),
          );
        }
        return ListView.builder(
          itemCount: controller.addresses.length,
          itemBuilder: (context, index) {
            final address = controller.addresses[index];
            return Slidable(
              endActionPane: ActionPane(
                motion: ScrollMotion(),
                children: [
                  SlidableAction(
                    onPressed: (context) {
                      // delete address logic
                      if (address.id != null) {
                        controller.deleteAddress(address.id!);
                      }
                    },
                    icon: Icons.delete_outline_outlined,
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    label: 'Delete',
                  ),
                ],
              ),
              child: ListTile(
                leading: Icon(_getIconByName("location_on")),
                title: Text(address.line1 ?? ''),
                subtitle: Text(address.city ?? ''),
                // onTap: () {
                //   Get.toNamed(Routes.EDIT_ADDRESS, arguments: address);
                // },
                trailing: IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () {
                    final address = controller.addresses[index];
                    Get.to(
                          () => EditAddressView(
                        initialPosition:
                        LatLng(address.latitude!, address.longitude!),
                        initialAddress: address.line1!,
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
          onPressed: () async{
            final result = await Get.toNamed(Routes.ADD_ADDRESS,id: 1);
            if (result != null) {
              controller.getAddress();
            }
          },
        child: Icon(Icons.add,color: Colors.white,),
      ),
    );
  }
  IconData _getIconByName(String iconName) {
    switch (iconName) {
      case 'work':
        return Icons.work;
      case 'home':
        return Icons.home;
      default:
        return Icons.location_on;
    }
  }
}
