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
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:new_version/new_version.dart';

class HomePage_View_NotSignIn extends StatelessWidget {
  HomePage_View_NotSignIn({Key? key}) : super(key: key);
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

    // final service = FlutterBackgroundService();
    // var isRunning = await service.isRunning();
    // if (isRunning) {
    //   service.invoke('stopBg');
    // }
  }

  @override
  Widget build(BuildContext context) {
    // CommonFunts.checkVersion(context);
    BottomNav_Controller navMain = Get.find();
    if (!Get.isRegistered<SignUp_Controller>()) Get.put(SignUp_Controller());

    final screens = fullScreen_NotSignIn();
    GetToken();
    //mainController mainCtrler = Get.find();
    return SafeArea(
      child: Obx(() => Scaffold(
          resizeToAvoidBottomInset: false,
          body: sign.token.value == ''
              ? Column(
                  children: [
                    Visibility(
                      visible: firstLoading.value,
                      child: OutlinedButton(
                          style: CommonConsts.buttonOutlineStyle,
                          onPressed: () async {
                            var url =
                                await Get.toNamed(CusRouteName.chooseUrlView);
                            if (url != '') {
                              var storage = GetStorage();
                              final url_Store = storage.read('url_Store');
                              if (url_Store != null) {
                                storage.remove('url_Store');
                              }
                              storage.write('url_Store', {'url_Store': url});
                              urlBase.url_Base = url;
                            } else {
                              messageBox.show_nackbar(
                                  message: 'Tải lại máy chủ thất bại');
                            }
                          },
                          child: textTemplate(
                              title: 'Làm mới máy chủ',
                              color: CommonConsts.prkColor)),
                    ),
                    Center(
                      child: Visibility(
                        visible: firstLoading.value,
                        child: ElevatedButton(
                          onPressed: () {
                            GetToken();
                          },
                          child: textTemplate(
                              title: 'Kết nối lại với máy chủ',
                              color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                )
              : screens[navMain.tabIndex.value],
          bottomNavigationBar:
              BottomCurvedNavigation_NoAccount_HomePage(height: Get.height))),
    );
  }

  fullScreen_NotSignIn() {
    return [
      trangChuMain_benhNhan_View(),
      bacSiMain_benhNhan_View(),
      // storeMain_View(),
      caiDatMain_View()
    ];
  }
}
