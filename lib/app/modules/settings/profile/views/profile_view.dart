import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/helper_functions.dart';
import '../../../../routes/app_pages.dart';
import '../../../../services/storage_service.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});
  @override
  Widget build(BuildContext context) {
    final dark = ExHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(
        //automaticallyImplyLeading: false,
        title: const Text('Settings'),
        centerTitle: false,
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage('https://scontent.fpnh11-2.fna.fbcdn.net/v/t39.30808-6/495946038_1388672195715464_7154702129285901641_n.jpg?_nc_cat=106&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeH1Or9hVNkWjXsBB9LRori199JQmrFwc6v30lCasXBzqx_pMNGPO4S7TzjOryP6PkiLp4uYxpfB_BN9xFwaQ25n&_nc_ohc=quuIqekcVBIQ7kNvwGG8IHI&_nc_oc=AdkxoIoze2oeuSm_feX2wdIuHYnm2iTzqcQp1l7-ZQMC4EyMmVjyA5A_Gy78zxokWaQ&_nc_zt=23&_nc_ht=scontent.fpnh11-2.fna&_nc_gid=anYi9OgSOJo6RAi4iJEhSg&oh=00_AfM6Oi9fIhLf10Wcq14kt4MvutFXmUgZT-yDfLIAyjFY4g&oe=6847CD4C'),
                            radius: 50,
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 35,
                              height: 35,
                              decoration: BoxDecoration(
                                color: dark ? Colors.black : Colors.white,
                                borderRadius: BorderRadius.circular(100)
                              ),
                              child: IconButton(onPressed: (){}, icon: Icon(Icons.camera_alt_rounded,size: 16,)),
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 10.0,),
                      Text("Heng Vibol",style: TextStyle(color: dark ? Colors.white : Colors.black,fontWeight: FontWeight.bold,fontSize: 16 ),)
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Profile",style: TextStyle(color: dark ? Colors.grey[600] : Colors.black, fontSize: 12,)),
                      Obx(()=>_buildSettingItem(
                          icon: Icon( controller.isDarkMode.value ? Icons.dark_mode : Icons.light_mode,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Dark mode',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          subtitle: Text(
                            controller.isDarkMode.value ? "Dark" : "Light",
                            style: TextStyle(
                              color: controller.isDarkMode.value ? Colors.grey : Colors.black54,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                          OnPressed: () => controller.toggleTheme()
                      ),),

                      _buildSettingItem(
                          icon: Icon( Icons.edit,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Edit Profile',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          OnPressed: (){}
                      ),
                      _buildSettingItem(
                          icon: Icon( Iconsax.location,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Addresses',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          OnPressed: (){
                            Get.toNamed(Routes.ADDRESSES,id: 1);
                          }
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Services",style: TextStyle(color: dark ? Colors.grey[600] : Colors.black, fontSize: 12,)),
                      _buildSettingItem(
                          icon: Icon( Iconsax.shopping_bag,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Orders',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          OnPressed: (){}
                      ),
                      _buildSettingItem(
                          icon: Icon( Iconsax.card_pos,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Payments',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          OnPressed: (){}
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Preferences",style: TextStyle(color: dark ? Colors.grey[600] : Colors.black, fontSize: 12,)),
                      _buildSettingItem(
                          icon: Icon( Iconsax.notification,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Notification',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          OnPressed: (){}
                      ),
                      _buildSettingItem(
                          icon: Icon( Icons.accessibility,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Accessibility',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          OnPressed: (){}
                      ),
                      _buildSettingItem(
                          icon: Icon( Icons.privacy_tip_rounded,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Privacy & Security',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          OnPressed: (){}
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Safety",style: TextStyle(color: dark ? Colors.grey[600] : Colors.black, fontSize: 12,)),
                      _buildSettingItem(
                          icon: Icon( Icons.report_problem,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Report technical problem',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          OnPressed: (){}
                      ),
                      _buildSettingItem(
                          icon: Icon( Icons.help,color: dark ? Colors.white: Colors.black,size: 18,),
                          title: Text('Help',style: TextStyle(color: dark ? Colors.white : Colors.black, fontSize: 12,),),
                          OnPressed: (){}
                      ),
                      SizedBox(
                        height: 20.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20.0),
                        child: Center(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.red),
                            ),
                              onPressed: (){
                              StorageService.delete(key: 'token');
                              Get.offAndToNamed(Routes.LOGIN);
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Logout",style: TextStyle(color: dark ? Colors.white : Colors.black,fontSize: 12),),
                              SizedBox(width: 5.0,),
                              Icon(Icons.logout,color: dark ? Colors.white : Colors.white,size: 14,)
                            ],
                          )),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ))
    );

  }
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }
  Widget _buildSettingItem({
    required Widget title,
    Widget? trailing,
    required Widget icon,
    Widget? subtitle,
    required VoidCallback? OnPressed,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: icon,
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      onTap: OnPressed,
    );
  }
}
