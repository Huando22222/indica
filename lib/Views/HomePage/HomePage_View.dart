import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
// import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/HomePage_View_NotSignIn.dart';
import 'package:fomes_mobile/Views/HomePage/bottom.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiMain_BS_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiMain_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiMain_benhNhan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/CaiDat/caiDatMain_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/DoiTac/guiBenh/guiBenh_DoiTac_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhMain_BacSi_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhMain_BenhNhan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhMain_PhongMach_BacSi_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhMain_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/trangChuMain_Admin_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/trangChuMain_BacSi_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/trangChuMain_doiTac_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/trangChuMain_benhNhan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/call_view.dart/incomming_call.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:new_version/new_version.dart';

import 'components/DoiTac/chietKhau/chietKhau_doiTac_View.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SignIn_Controller sign = Get.find();
  // void listenBackGroundSerivce() {
  //   FlutterBackgroundService().on('call_request').listen((event) {
  //     // Get.offAll(() => incomming_call(), arguments: event);
  //   });
  // }

  void checkPauseAccount() async {
    try {
      khamBenhController kbcltr = Get.find();
      var resIduser = await kbcltr.Get_IdUser();
      if (resIduser.Succeeded) {
        var iduser = CommonFunts.convertTolowerAllkeys(resIduser.Data);
        if (iduser['pause'] == null) iduser['pause'] = false;
        if (iduser['pause']) {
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
          Get.offAll(HomePage_View_NotSignIn());
        } else {
          if (sign.infoSaveUser.length == 0) return;
          Timer.periodic(Duration(minutes: 15), (timer) async {
            var resIduser = await kbcltr.Get_IdUser();
            if (resIduser.Succeeded) {
              if (resIduser.Data == null) {
                timer.cancel();
                return;
              }
              ;
              var iduser = CommonFunts.convertTolowerAllkeys(resIduser.Data);
              if (iduser['pause'] == null) iduser['pause'] = false;
              if (iduser['pause']) {
                timer.cancel();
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
                Get.offAll(HomePage_View_NotSignIn());
              }
            }
          });
        }
      }
    } catch (e) {}
  }

  @override
  void initState() {
    super.initState();
    //CommonFunts.checkVersion(context);
    // listenBackGroundSerivce();
    checkPauseAccount();
    //tạm thời đóng notifi
    // AwesomeNotifications().isNotificationAllowed().then((allowed) => {
    //       if (!allowed)
    //         {
    //           showDialog(
    //               context: (context),
    //               builder: (context) => AlertDialog(
    //                     title: Text('Allow Notifications'),
    //                     content: Text(
    //                         'Our app would like to send you notifications'),
    //                     actions: [
    //                       TextButton(
    //                           onPressed: () {
    //                             Navigator.pop(context);
    //                           },
    //                           child: Text(
    //                             'Don\'t Allow',
    //                             style:
    //                                 TextStyle(color: Colors.grey, fontSize: 18),
    //                           )),
    //                       TextButton(
    //                           onPressed: () {
    //                             AwesomeNotifications()
    //                                 .requestPermissionToSendNotifications()
    //                                 .then((_) => Navigator.pop(context));
    //                           },
    //                           child: Text(
    //                             'Allow',
    //                             style: TextStyle(
    //                                 color: Colors.teal,
    //                                 fontWeight: FontWeight.bold,
    //                                 fontSize: 18),
    //                           ))
    //                     ],
    //                   ))
    //         }
    //     });
  }

  @override
  void dispose() {
    // AwesomeNotifications().actionSink.close();
    // AwesomeNotifications().createdSink.close();
    super.dispose();
  }

  // runBackground() async {
  //   final service = FlutterBackgroundService();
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
  //     Timer.periodic(Duration(seconds: 10), (timer) {
  //       FlutterBackgroundService().invoke("ifo_acc", {"info": jsonInfo});
  //       timer.cancel();
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    // if (sign.notifi.value) {
    //   runBackground();
    // } else {
    //   final service = FlutterBackgroundService();
    //   service.invoke('stopBg');
    // }
    final screens = fullScreen_SignIn();
    if (!Get.isRegistered<BottomNav_Controller>()) {
      Get.put(BottomNav_Controller());
    }
    BottomNav_Controller navMain = Get.find();
    return SafeArea(
      child: Obx(() => Scaffold(
            resizeToAvoidBottomInset: false,
            body: Column(
              children: [
                Flexible(flex: 9, child: screens[navMain.tabIndex.value]),
                // Visibility(
                //   visible: true,
                //   child: Flexible(
                //     flex: 1,
                //     child: StreamBuilder<Map<String, dynamic>?>(
                //       stream: FlutterBackgroundService().on('call_request'),
                //       builder: (context, snapshot) {
                //         if (!snapshot.hasData) {
                //           return const Center(
                //             child: CircularProgressIndicator(),
                //           );
                //         }

                //         final data = snapshot.data!;

                //         return Center();
                //       },
                //     ),
                //   ),
                // )
              ],
            ),
            //  GetBuilder<BottomNav_Controller>(builder: (navMain) {
            //   return screens[navMain.tabIndex.value];
            // }),
            bottomNavigationBar:
                //  sign.roles.contains(Roles.Guest)
                //     ? ((sign.PTNID.value == '' || sign.PTNID.value == 'null')
                //         ? BottomCurvedNavigation_NoAccount_HomePage()
                //         : BottomCurvedNavigation_HomePage(height: Get.height)):
                sign.roles.contains(Roles.Partner)
                    ? BottomCurvedNavigation_HomePage_DoiTac(height: Get.height)
                    : BottomCurvedNavigation_HomePage(height: Get.height),
          )),
    );
  }

  fullScreen_NotMapPtn_SignIn() {
    return [
      sign.roles.contains(Roles.Admin)
          ? trangChuMain_Admin_View()
          : (sign.roles.contains(Roles.Guest)
              ? trangChuMain_benhNhan_View()
              : (sign.roles.contains(Roles.Doctor)
                  ? trangChuMain_bacSi_View()
                  : Center(child: Text('')))),
      sign.roles.contains(Roles.Guest)
          ? bacSiMain_benhNhan_View()
          : (sign.roles.contains(Roles.Doctor)
              ? bacSiMain_BS_View()
              : bacSiMain_View()),
      // storeMain_View(),
      caiDatMain_View()
    ];
  }

  fullScreen_SignIn() {
    if (sign.roles.contains(Roles.Partner)) {
      return [
        trangChuMain_doiTac_View(),
        guiBenh_DoiTac_View(),
        chietKhau_doiTac_View(),
        caiDatMain_View()
      ];
    } else {
      return [
        sign.roles.contains(Roles.Guest)
            ? trangChuMain_benhNhan_View()
            : (sign.roles.contains(Roles.Doctor)
                ? trangChuMain_bacSi_View()
                : Center(child: Text(''))),
        sign.roles.contains(Roles.Guest)
            ? bacSiMain_benhNhan_View()
            : (sign.roles.contains(Roles.Doctor)
                ? bacSiMain_BS_View()
                : bacSiMain_View()),
        sign.roles.contains(Roles.Guest)
            ? khamBenhMain_BenhNhan_View()
            : (sign.roles.contains(Roles.Doctor)
                ? (CommonConsts.FOMESCurrentType == CommonConsts.FOMES_TYPE
                    ? khamBenhMain_BacSi_View()
                    : khamBenhMain_PhongMach_BacSi_View())
                : khamBenhMain_view()),
        // storeMain_View(),
        caiDatMain_View()
      ];
    }
  }
}
