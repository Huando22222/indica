import 'package:flutter/material.dart';
// import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/bottom.dart';
import 'package:fomes_mobile/Views/HomePage/components/CaiDat/caiDatMain_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/trangChuMain_Admin_View.dart';

import 'package:fomes_mobile/Views/HomePage/components/admin/DoanhSo/doanhSo_Admin_View.dart';
import 'package:get/get.dart';
// import 'package:new_version/new_version.dart';

import '../../Consts/CommonConsts.dart';

class HomePageAdmin_View extends StatelessWidget {
  HomePageAdmin_View({Key? key}) : super(key: key);
  final SignIn_Controller sign = Get.find();
  // stopService() async {
  //   final service = FlutterBackgroundService();
  //   var isRunning = await service.isRunning();
  //   if (isRunning) {
  //     service.invoke('stopBg');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    //CommonFunts.checkVersion(context);
    // stopService();
    final screens = fullScreen_SignIn();
    if (!Get.isRegistered<BottomNav_Controller>()) {
      Get.put(BottomNav_Controller());
    }
    BottomNav_Controller navMain = Get.find();
    return SafeArea(
      child: Obx(() => Scaffold(
            resizeToAvoidBottomInset: false,
            body: screens[navMain.tabIndex.value],
            bottomNavigationBar:
                BottomCurvedNavigation_Admin_HomePage(height: Get.height),
          )),
    );
  }

  fullScreen_SignIn() {
    return [trangChuMain_Admin_View(), doanhSo_Admin_View(), caiDatMain_View()];
  }
}
