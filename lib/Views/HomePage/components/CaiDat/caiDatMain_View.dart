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

class caiDatMain_View extends StatelessWidget {
  caiDatMain_View({Key? key}) : super(key: key);
  final indexselect = 0.obs;
  SignIn_Controller sign = Get.find();

  commpleteMap(String role, BuildContext context) async {
    try {
      CommonConsts.showdismiss();
      var res = await sign.SignIn_Active(
          username: sign.Username.value, pass: sign.Password.value);
      if (res.Succeeded) {
        BottomNav_Controller navMain = Get.find();
        navMain.changeTabIndex(0);
        Get.offAllNamed(CusRouteName.mainPage);
      }
    } catch (e) {
      print("error: " + e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          final shouldPop = await onPressBack(context);
          return shouldPop ?? false;
        },
        child: Scaffold(
          body: sign.Username.value == ''
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: Get.width * 0.6,
                        child: OutlinedButton(
                            style: CommonConsts.buttonOutlineStyle,
                            onPressed: () async {
                              ScanQR_Active();
                            },
                            child: textTemplate(
                                title: 'Kích hoạt tài khoản',
                                color: CommonConsts.prkColor)),
                      ),
                      SizedBox(
                        width: Get.width * 0.6,
                        child: OutlinedButton(
                            style: CommonConsts.buttonOutlineStyle,
                            onPressed: () {
                              Get.offAllNamed(CusRouteName.dangNhap);
                            },
                            child: textTemplate(
                                title: 'Đăng nhập / Đăng ký',
                                color: CommonConsts.prkColor)),
                      ),
                      SizedBox(
                        width: Get.width * 0.6,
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
                                Get.delete<khamBenhController>();
                                Get.delete<Patient_Controler>();
                                Get.delete<PhongKhamController>();
                                Navigator.pop(context, false);
                                Get.offAll(HomePage_View_NotSignIn());
                                messageBox.show_nackbar(
                                    message: 'Làm mới máy chủ thành công',
                                    iconwarning: TypeIconWarning.info);
                              } else {
                                messageBox.show_nackbar(
                                    message: 'Tải lại máy chủ thất bại');
                              }
                            },
                            child: textTemplate(
                                title: 'Làm mới máy chủ',
                                color: CommonConsts.prkColor)),
                      ),
                      Visibility(
                        visible: CommonConsts.fomesApp,
                        child: SizedBox(
                          width: Get.width * 0.6,
                          child: OutlinedButton(
                              style: CommonConsts.buttonOutlineStyle,
                              onPressed: () async {
                                final storage = GetStorage();
                                final _DCOMID_main =
                                    storage.read('DCOMID_main');
                                if (_DCOMID_main != null) {
                                  storage.remove('DCOMID_main');
                                  CommonConsts.DCOMID_main = '';
                                  urlBase.url_Base = urlBase.url_fomesapi;
                                }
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
                                BottomNav_Controller navMain = Get.find();
                                navMain.changeTabIndex(0);
                                Get.offAllNamed(
                                    (CusRouteName_FomesApp.mainPage));
                              },
                              child: textTemplate(
                                  title: 'Chọn lại máy chủ',
                                  color: CommonConsts.prkColor)),
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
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
                          Obx(() => Visibility(
                                visible: (!sign.lstPhongKham.isNotEmpty &&
                                    sign.Username.value != ''),
                                child: _builtItemCaiDat(
                                    context: context,
                                    title: 'Kết nối phòng khám',
                                    typeItem: 0,
                                    indexItem: 0),
                              )),
                          Visibility(
                            visible: false,
                            child: _builtItemCaiDat(
                                context: context,
                                title: keyLang.a_103_DangKyCuaHang.tr,
                                typeItem: 1,
                                indexItem: 1),
                          ),
                          // _builtItemCaiDat(
                          //     context: context,
                          //     title: keyLang.a_104_ThongTinCaNhan.tr,
                          //     typeItem: 2,
                          //     indexItem: 2),
                          _KiemTraPhienBan(context),
                          _builtItemCaiDat(
                              context: context,
                              title: 'Đổi mật khẩu',
                              typeItem: 4,
                              indexItem: 4),
                          Visibility(
                            visible: sign.isAdminPage.value &&
                                sign.roles.contains(Roles.Admin),
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Container(
                                decoration: CommonConsts.decorItemList(),
                                child: ListTile(
                                  title: Text(
                                    'Trang cá nhân',
                                    style: CommonConsts.TextStyle_Font01_Regular
                                        .copyWith(
                                            fontSize: 18, color: Colors.green),
                                  ),
                                  trailing: IconButton(
                                    onPressed: () async {
                                      sign.isAdminPage.value =
                                          !sign.isAdminPage.value;
                                      BottomNav_Controller tabMain = Get.find();
                                      tabMain.tabIndex.value = 0;
                                      Navigator.pop(context, false);
                                      Get.offAllNamed(CusRouteName.mainPage);
                                    },
                                    icon: Icon(
                                      FontAwesomeIcons.personChalkboard,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          //TODO:BTN TRANG ADMIN
                          Visibility(
                            visible: !sign.isAdminPage.value &&
                                sign.roles.contains(Roles.Admin),
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Container(
                                decoration: CommonConsts.decorItemList(),
                                child: ListTile(
                                  title: Text(
                                    'Trang Admin',
                                    style: CommonConsts.TextStyle_Font01_Regular
                                        .copyWith(
                                            fontSize: 18, color: Colors.green),
                                  ),
                                  trailing: IconButton(
                                    onPressed: () async {
                                      sign.isAdminPage.value =
                                          !sign.isAdminPage.value;
                                      BottomNav_Controller tabMain = Get.find();
                                      tabMain.tabIndex.value = 0;
                                      Navigator.pop(context, false);
                                      Get.offAllNamed(
                                          CusRouteName.HomePage_Admin);
                                    },
                                    icon: Icon(
                                      FontAwesomeIcons.houseFlag,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          //TODO: BTN XÓA TÀI KHOẢN
                          Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Container(
                              decoration: CommonConsts.decorItemList(),
                              child: ListTile(
                                title: Text(
                                  'Xóa tài khoản',
                                  style: CommonConsts.TextStyle_Font01_Regular
                                      .copyWith(
                                          fontSize: 18, color: Colors.green),
                                ),
                                trailing: IconButton(
                                  onPressed: () async {
                                    messageBox.default_YesNoAlert(
                                        title: 'Thông báo',
                                        Content: textTemplate(
                                            title:
                                                "Tất cả thông tin của tài khoản sẽ bị xóa vĩnh viễn, bạn đồng ý xóa?"),
                                        YesClick: () async {
                                          try {
                                            khamBenhController kbCtrl =
                                                Get.find();
                                            var res =
                                                await kbCtrl.StopAccount();
                                            if (res.Succeeded) {
                                              //TODO: thoát khỏi màn hình sau khi xóa bệnh nhân
                                              GetStorage().remove('loginInfo');

                                              SignIn_Controller sign =
                                                  Get.find();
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
                                              BottomNav_Controller tabMain =
                                                  Get.find();
                                              tabMain.tabIndex.value = 0;
                                              Navigator.pop(context, false);
                                              Get.offAll(
                                                  HomePage_View_NotSignIn());
                                            } else {
                                              Get.back();
                                              messageBox.show_nackbar(
                                                  message: 'Cập nhật thất bại',
                                                  iconwarning:
                                                      TypeIconWarning.info);
                                            }
                                          } catch (e) {
                                            messageBox.show_nackbar(
                                                message: e.toString());
                                          }
                                        },
                                        NoClick: () {
                                          Get.back();
                                        });
                                  },
                                  icon: Icon(
                                    Icons.delete_forever_outlined,
                                    color: Colors.red,
                                    size: 40,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // _builtItemCaiDat(
                          //     context: context,
                          //     title: 'Nhận thông báo',
                          //     typeItem: 5,
                          //     indexItem: 5),
                          // Padding(
                          //   padding: const EdgeInsets.all(5.0),
                          //   child: Container(
                          //     decoration: CommonConsts.decorItemList(),
                          //     child: ListTile(
                          //       title: Text(
                          //         'Làm mới máy chủ',
                          //         style: CommonConsts.TextStyle_Font01_Regular
                          //             .copyWith(
                          //                 fontSize: 18, color: Colors.green),
                          //       ),
                          //       trailing: IconButton(
                          //         onPressed: () async {
                          //           var storage = GetStorage();
                          //           var url = await Get.toNamed(
                          //               CusRouteName.chooseUrlView);
                          //           if (url != '') {
                          //             try {
                          //               final url_Store =
                          //                   storage.read('url_Store');
                          //               if (url_Store != null) {
                          //                 storage.remove('url_Store');
                          //               }
                          //               storage.write(
                          //                   'url_Store', {'url_Store': url});
                          //               urlBase.url_Base = url;
                          //               Get.delete<khamBenhController>();
                          //               Get.delete<Patient_Controler>();
                          //               Get.delete<PhongKhamController>();
                          //               Navigator.pop(context, false);

                          //               Get.offAllNamed(CusRouteName.mainPage);
                          //               messageBox.show_nackbar(
                          //                   message:
                          //                       'Làm mới máy chủ thành công',
                          //                   iconwarning: TypeIconWarning.info);
                          //             } catch (e) {}
                          //           } else {
                          //             messageBox.show_nackbar(
                          //                 message: 'Tải lại máy chủ thất bại');
                          //           }
                          //         },
                          //         icon: Icon(
                          //           FontAwesomeIcons.rotate,
                          //           color: Colors.amber,
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          Visibility(
                            visible: CommonConsts.fomesApp,
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Container(
                                decoration: CommonConsts.decorItemList(),
                                child: ListTile(
                                  title: Text(
                                    'Chọn lại máy chủ',
                                    style: CommonConsts.TextStyle_Font01_Regular
                                        .copyWith(
                                            fontSize: 18, color: Colors.green),
                                  ),
                                  trailing: IconButton(
                                    onPressed: () async {
                                      final storage = GetStorage();
                                      final _DCOMID_main =
                                          storage.read('DCOMID_main');
                                      if (_DCOMID_main != null) {
                                        storage.remove('DCOMID_main');
                                        CommonConsts.DCOMID_main = '';
                                        urlBase.url_Base = urlBase.url_fomesapi;
                                      }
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

                                      BottomNav_Controller navMain = Get.find();
                                      navMain.changeTabIndex(0);
                                      Get.offAllNamed(
                                          (CusRouteName_FomesApp.mainPage));
                                    },
                                    icon: Icon(
                                      FontAwesomeIcons.server,
                                      color: Colors.amber,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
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

  Padding _KiemTraPhienBan(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        decoration: CommonConsts.decorItemList(),
        child: ListTile(
          title: Text(
            'Kiểm tra phiên bản',
            style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                fontSize: 18, color: Colors.green),
          ),
          trailing: IconButton(
            onPressed: () async {
              CommonFunts.checkVersion1(context);
            },
            icon: Icon(
              Icons.upgrade_sharp,
              color: Colors.blueAccent,
              size: 40,
            ),
          ),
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
              trailing: typeItem == 0
                  ? _builItemRegisterClinic(context)
                  : (typeItem == 1
                      ? _buildRegisterShop()
                      : (typeItem == 2
                          ? _buildInfo()
                          : (typeItem == 3
                              ? _buidlDangXuat(context)
                              : (typeItem == 4
                                  ? _buildDoiMatKhau()
                                  : _buildNhanGThongBao())))),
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
                    //   // final service = FlutterBackgroundService();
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
  //     Timer.periodic(Duration(seconds: 3), (timer) {
  //       FlutterBackgroundService().invoke("ifo_acc", {"info": jsonInfo});
  //       timer.cancel();
  //     });
  //   }
  // }

  Widget _builItemRegisterClinic(BuildContext context) {
    return Container(
      width: 50,
      child: Center(
        child: IconButton(
          onPressed: () async {
            indexselect.value = 0;

            ScanQR_ActiveWithTypeRoles(context);
          },
          icon: Icon(
            Icons.app_registration_rounded,
            color: indexselect.value == 0 ? Colors.blue : Colors.green,
            size: 30,
          ),
        ),
      ),
    );
  }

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

  void ScanQR_ActiveWithTypeRoles(BuildContext context) async {
    await Future.delayed(Duration(seconds: 1));
    var resQR_code = await Get.to(() => qrScanner()); //lấy mã code
    if (resQR_code == 'nodata popscope' || resQR_code == 'nodata') return;
    CommonConsts.showWaitData('Đang kết nối phòng khám');
    khamBenhController kbCtrl = Get.find();
    var resIduser = await kbCtrl.Get_IdUser();
    if (resIduser.Succeeded) {
      var iduser = CommonFunts.convertTolowerAllkeys(resIduser.Data);
      if (iduser['typeactive'] == 1) {
        Patient_Controler kbCltr = Get.find();
        var res =
            await kbCltr.Mock_AccountMobiWithAccountFomes(idfomes: resQR_code);
        if (res.Succeeded) {
          //load lại dữ liệu (resign)
          var r = CommonFunts.convertTolowerAllkeys(res.Data);
          commpleteMap(r['typeroles'], context);
          CommonConsts.showdismiss();
        } else if (res.Message == '200') {
          messageBox.show_nackbar(message: 'Tài khoản không hợp lệ (code 200)');
          CommonConsts.showdismiss();
          return;
        } else if (res.Message == '400') {
          messageBox.show_nackbar(
              message: 'Chưa tạo tài khoản fomes cho nhân viên này');
          CommonConsts.showdismiss();
          return;
        } else {
          messageBox.show_nackbar(message: 'Kết nối tài khoản thất bại');
          CommonConsts.showdismiss();
          return;
        }
      } else if (iduser['typeactive'] == 2) {
        iduser['Mock_AccountMobiWithAccountFomes'] = resQR_code;
        Get.to(() => sendOTP(), arguments: iduser);
        CommonConsts.showdismiss();
      }
    }
  }

  void ScanQR_Active() async {
    var resQR_code = await Get.to(() => qrScanner()); //lấy mã code
    await Future.delayed(Duration(seconds: 1));

    ///mk0DjKsD8XDzoQYFXLqC+A==\
    CommonConsts.showWaitData('Đang kết nối phòng khám');
    try {
      Patient_Controler kbCltr = Get.find();
      var res = await kbCltr.Check_AccountMapMobiFomes(
          idUser: resQR_code); //'/rkPMITMiyEOGIJiAeeYD2A==\\'
      if (res.Succeeded) {
        Map info = CommonFunts.convertTolowerAllkeys(res.Data);
        if (info['typeactive'] == 1) {
          //kích hoạt trực tiếp
          try {
            Get.to(() => changePassDefault(), arguments: info['username']);
          } catch (e) {
            print(e);
          }
        } else if (info['typeactive'] == 2) {
          //kích hoạt OTP
          Get.to(() => sendOTP(), arguments: info);
        }
      } else if (res.Message.toString() == "Account Aldready Active") {
        messageBox.show_nackbar(
            message: 'Tài khoản đã được sử dụng',
            iconwarning: TypeIconWarning.info,
            duration: Duration(seconds: 3));
      } else {
        messageBox.show_nackbar(message: 'Mã kích hoạt không đúng');
      }
    } catch (e) {
      print(e);
    }

    CommonConsts.showdismiss();
  }
}
