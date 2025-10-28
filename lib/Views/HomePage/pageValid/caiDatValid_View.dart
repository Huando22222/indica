import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Consts/Routes_FomesApp.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/HomePage_View_NotSignIn.dart';
import 'package:fomes_mobile/Views/HomePage/components/CaiDat/thongTinCaNhan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/HomePage/components/OTP/changePassDefault.dart';
import 'package:fomes_mobile/Views/HomePage/components/OTP/sendOTP.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:fomes_mobile/Views/TemplateUI/qrScanner.dart';
import 'package:fomes_mobile/Views/login/login_View.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class caiDatValid_View extends StatelessWidget {
  caiDatValid_View({Key? key}) : super(key: key);
  final indexselect = 0.obs;
  SignIn_Controller sign = Get.find();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          final shouldPop = await onPressBack(context);
          return shouldPop ?? false;
        },
        child: Scaffold(
          body: Column(
            children: [
              SizedBox(
                height: 50,
                child: Container(
                  decoration: CommonConsts.decorAppbar,
                  child: Row(
                    children: [
                      Expanded(
                        child: Center(
                          child: Text(
                            keyLang.a_42_Cai_dat.tr,
                            style: CommonConsts.TextStyle_Font01.copyWith(
                                color: Colors.white, fontSize: 22),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  children: [
                    _builtItemCaiDat(
                        context: context,
                        title: keyLang.a_105_DangXuat.tr,
                        typeItem: 3,
                        indexItem: 3),
                  ],
                ),
              ),
            ],
          ),
          // bottomNavigationBar:
          //     BottomCurvedNavigation_HomePage(height: Get.height),
          // bottomNavigationBar: CustomNavigation_HomePage(
          //   height: Get.height,
          // ),
        ),
      ),
    );
  }

  Obx _builtItemCaiDat(
      {required BuildContext context,
      required String title,
      required int typeItem,
      required int indexItem,
      String? subTile}) {
    return Obx(() => Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
            decoration: CommonConsts.decorItemList(
              backcolor: indexItem == indexselect.value
                  ? Colors.green
                  : Colors.transparent,
            ),
            child: ListTile(
              title: Text(
                title,
                style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                    fontSize: 18,
                    color: indexselect.value == indexItem
                        ? Colors.blue
                        : Colors.green),
              ),
              selected: indexItem == indexselect.value,
              //selectedColor: Colors.green,
              subtitle: Text(subTile ?? ''),
              onTap: () => indexselect.value = indexItem,
              trailing: typeItem == 1
                  ? _buildRegisterShop()
                  : (typeItem == 2
                      ? _buildInfo()
                      : (typeItem == 3
                          ? _buidlDangXuat(context)
                          : (typeItem == 4
                              ? _buildDoiMatKhau()
                              : _buildNhanGThongBao()))),
            ),
          ),
        ));
  }

  Widget _buildDoiMatKhau() {
    return Container(
      width: 50,
      child: Center(
        child: IconButton(
          onPressed: () async {
            indexselect.value = 4;
            Get.to(() => changePassDefault());
          },
          icon: Icon(
            FontAwesomeIcons.key,
            color: indexselect.value == 4 ? Colors.blue : Colors.green,
            size: 25,
          ),
        ),
      ),
    );
  }

  Widget _buildNhanGThongBao() {
    return Container(
      width: 50,
      child: Center(
        child: IconButton(
          onPressed: () async {
            indexselect.value = 5;
            var title = '';
            if (!sign.notifi.value) {
              title = 'Nhận thông báo ứng dụng?';
            } else {
              title = 'Tắt thông báo ứng dụng?';
            }
            messageBox.default_YesNoAlert(
                title: 'Thông báo',
                Content: textTemplate(title: title),
                YesClick: () async {
                  try {
                    // if (!sign.notifi.value) {
                    //   runBackground();
                    // } else {
                    //   final service = FlutterBackgroundService();
                    //   var isRunning = await service.isRunning();
                    //   if (isRunning) {
                    //     service.invoke('stopBg');
                    //   }
                    // }
                    var storage = GetStorage();
                    final infoLogin = storage.read('loginInfo');
                    infoLogin['notifi'] =
                        sign.notifi.value = !sign.notifi.value;
                    storage.write('loginInfo', infoLogin);
                    Get.back();
                    messageBox.show_nackbar(
                        message: 'Cập nhật thành công',
                        iconwarning: TypeIconWarning.info);
                  } catch (e) {
                    messageBox.show_nackbar(message: e.toString());
                  }
                },
                NoClick: () {
                  Get.back();
                });
          },
          icon: Obx(() => Icon(
                sign.notifi.value
                    ? Icons.notifications_on_outlined
                    : Icons.notifications_off_outlined,
                color: sign.notifi.value ? Colors.blue : Colors.brown,
                size: 30,
              )),
        ),
      ),
    );
  }

  // runBackground() async {
  //   // final service = FlutterBackgroundService();
  //   var isRunning = await service.isRunning();
  //   if (isRunning) {
  //   } else {
  //     service.startService();
  //   }
  //   isRunning = await service.isRunning();
  //   if (isRunning) {
  //     Map info = {
  //       'token': sign.token.value,
  //       'dcomid': sign.DCOMID.value,
  //       'username': sign.Username.value,
  //       'password': sign.Password.value,
  //       'empid': sign.EMPID.value,
  //       'ptnid': sign.PTNID.value,
  //       'roles': sign.roles,
  //       'userid': sign.lstPhongKham[0]['userid']
  //     };
  //     String jsonInfo = JsonEncoder().convert(info);
  //     print('infobackgroud: ' + jsonInfo);
  //     Timer.periodic(Duration(seconds: 3), (timer) {
  //       FlutterBackgroundService().invoke("ifo_acc", {"info": jsonInfo});
  //       timer.cancel();
  //     });
  //   }
  // }

  Widget _buildRegisterShop() {
    return Container(
      width: 50,
      child: Icon(
        Icons.shopify_rounded,
        color: indexselect.value == 1 ? Colors.blue : Colors.green,
        size: 30,
      ),
    );
  }

  Widget _buildInfo() {
    return Container(
      width: 50,
      child: InkWell(
        onTap: () {
          indexselect.value = 2;
          Get.to(() => thongTinCaNhan_View());
        },
        child: Icon(
          FontAwesomeIcons.userPen,
          color: indexselect.value == 2 ? Colors.blue : Colors.green,
          size: 25,
        ),
      ),
    );
  }

  _buidlDangXuat(BuildContext context) {
    return Container(
      width: 50,
      child: IconButton(
        icon: Icon(
          FontAwesomeIcons.rightFromBracket,
          color: indexselect.value == 3 ? Colors.blue : Colors.green,
          size: 25,
        ),
        onPressed: () {
          indexselect.value = 3;
          showDialog(
              context: context,
              builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(20.0))),
                      content: Container(
                        height: 100,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Text(keyLang.a_53_Thong_Bao.tr,
                                    style:
                                        CommonConsts.TextStyle_Font01.copyWith(
                                            fontSize: 16,
                                            color: CommonConsts.prkColor)),
                              ),
                            ),
                            Divider(
                              color: Colors.grey,
                              height: 4.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Center(
                                child: Text(keyLang.a_106_BanMuonDangXuat.tr,
                                    style:
                                        CommonConsts.TextStyle_Font01.copyWith(
                                            fontSize: 16, color: Colors.blue)),
                              ),
                            )
                          ],
                        ),
                      ),
                      actions: <Widget>[
                        TextButton(
                            onPressed: () {
                              GetStorage().remove('loginInfo');

                              SignIn_Controller sign = Get.find();
                              sign.infoSaveUser = Map();
                              sign.roles.value = [];
                              sign.token.value = '';
                              sign.Username.value = '';
                              sign.DCOMID.value = '';
                              sign.PTNID.value = '';
                              sign.ptnname.value = '';
                              sign.ptnphone.value = '';
                              sign.ClinicName.value = '';
                              sign.EMPID.value = '';
                              sign.hirhid.value = '';
                              sign.hirid.value = '';
                              sign.hirname.value = '';
                              sign.hirhid.value = '';
                              sign.specid.value = '';
                              sign.mainViewExist.value = false;
                              sign.notifi.value = true;
                              BottomNav_Controller tabMain = Get.find();
                              tabMain.tabIndex.value = 0;
                              Navigator.pop(context, false);
                              Get.offAll(
                                  HomePage_View_NotSignIn()); // Get.offAllNamed(CusRouteName.dangNhap);
                            },
                            child: Text(
                              keyLang.a_98_DongY.tr,
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  fontSize: 16),
                            )),
                        TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text(keyLang.a_99_BoQua.tr,
                                style: CommonConsts.TextStyle_Font01.copyWith(
                                    fontSize: 16))),
                      ]));
        },
      ),
    );
  }

  onPressBack(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0))),
                content: Container(
                  height: 80,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Text(keyLang.a_53_Thong_Bao.tr,
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  fontSize: 16, color: Colors.brown)),
                        ),
                      ),
                      Divider(
                        color: Colors.grey,
                        height: 4.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Center(
                          child: Text(keyLang.a_70_Ban_muon_thoat_ung_dung.tr,
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  fontSize: 16, color: Colors.blue)),
                        ),
                      )
                    ],
                  ),
                ),
                actions: <Widget>[
                  TextButton(
                      onPressed: () {
                        //Get.offAll(trangChuMain_View());
                        // Navigator.pop(context, true);
                        if (Platform.isIOS) {
                          exit(0);
                        } else {
                          SystemNavigator.pop();
                        }
                      },
                      child: Text(
                        keyLang.a_98_DongY.tr,
                        style: CommonConsts.TextStyle_Font01.copyWith(
                            fontSize: 16),
                      )),
                  TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text(keyLang.a_99_BoQua.tr,
                          style: CommonConsts.TextStyle_Font01.copyWith(
                              fontSize: 16))),
                ]));
  }
}
