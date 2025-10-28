import 'package:flutter/material.dart';
// import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/SignUp/SingUp_Controller.dart';
// ignore: unused_import
import 'package:fomes_mobile/Services/Repo/SignUp/SignUp_repoImpl.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/bottom.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiMain_benhNhan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/CaiDat/caiDatMain_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/trangChuMain_benhNhan_View.dart';
import 'package:fomes_mobile/Views/HomePage/pageValid/caiDatValid_View.dart';
import 'package:fomes_mobile/Views/HomePage/pageValid/trangBaValid_view.dart';
import 'package:fomes_mobile/Views/HomePage/pageValid/trangHaiValid_view.dart';
import 'package:fomes_mobile/Views/HomePage/pageValid/trangMotValid_view.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:new_version/new_version.dart';

class HomePage_View_Valid extends StatelessWidget {
  HomePage_View_Valid({Key? key}) : super(key: key);
  final SignIn_Controller sign = Get.find();
  final firstLoading = false.obs;
  GetToken() async {
    CommonConsts.showWaitData('Đang tải dữ liệu');
    if (sign.token.value == '') {
      sign.DCOMID.value = CommonConsts.DCOMID_main;
      // sign.ClinicName.value = CommonConsts.ClinicName_main;

      SignUp_Controller signUp = Get.find();
      var res = await signUp.GetToken();
      sign.token.value = res;
      if (sign.token.value != '') {}
    }
    firstLoading.value = true;
    CommonConsts.showdismiss();

    //   final service = FlutterBackgroundService();
    //   var isRunning = await service.isRunning();
    //   if (isRunning) {
    //     service.invoke('stopBg');
    //   }
  }

  @override
  Widget build(BuildContext context) {
    //CommonFunts.checkVersion(context);
    BottomNav_Controller navMain = Get.find();
    if (!Get.isRegistered<SignUp_Controller>()) Get.put(SignUp_Controller());

    final screens = fullScreen_NotSignIn();
    GetToken();
    //mainController mainCtrler = Get.find();
    return SafeArea(
      child: Obx(() => Scaffold(
          resizeToAvoidBottomInset: false,
          body: screens[navMain.tabIndex.value],
          bottomNavigationBar:
              BottomCurvedNavigation_Valid_HomePage(height: Get.height))),
    );
  }

  fullScreen_NotSignIn() {
    return [
      trangMotValid_view(),
      trangHaiValid_view(),
      trangBaValid_view(),
      caiDatValid_View()
    ];
  }
}
