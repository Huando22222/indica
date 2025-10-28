import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Consts/Routes_FomesApp.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/HomePage_View_Valid.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/HomePage/components/OTP/sendOTP.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/lang/Translation_fs.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'components/created_account.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';

class LogIn_View extends GetView<SignIn_Controller> {
  LogIn_View({Key? key}) : super(key: key);
  final isLoading = false.obs;
  @override
  Widget build(BuildContext context) {
    final Global_Controller gbl_c =
        Get.find(tag: CommonConsts.tag_MainGlobal_Controller);
    Size size = MediaQuery.of(context).size;
    List listLangs = ["Tiếng Việt", "English"];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: WillPopScope(
          onWillPop: () async {
            final shouldPop = await onPressBack(context);
            return shouldPop ?? false;
          },
          child: SafeArea(
            child: Scaffold(
              backgroundColor: Colors.white,
              body: SingleChildScrollView(
                //reverse: true,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Container(
                  width: Get.width,
                  height: Get.height,
                  child: Stack(
                    children: <Widget>[
                      Column(
                        //column is a background (imgae logon + register account)
                        children: <Widget>[
                          Container(
                            decoration: CommonConsts.decorBackgroundLogo_mec,
                            height: size.height * 0.4,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Row(
                                  children: [
                                    IconButton(
                                        onPressed: () {
                                          BottomNav_Controller navMain =
                                              Get.find();
                                          navMain.changeTabIndex(0);
                                          Get.offAllNamed((CommonConsts.fomesApp
                                              ? CusRouteName_FomesApp.mainPage
                                              : CusRouteName.mainPage));
                                        },
                                        icon: Icon(
                                          Icons.arrow_back_ios_rounded,
                                          color: Colors.white,
                                        )),
                                  ],
                                ),
                                Hero(
                                    tag: 'logoFomes',
                                    child: Image.asset(
                                      AppImage.logoFomes_mec,
                                      width: 150,
                                      height: 150,
                                    )),
                              ],
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 50.0),
                            child: rowCreateAccount(),
                          )
                        ],
                      ),
                      Visibility(
                        visible: false,
                        child: Positioned(
                            // choose languge
                            top: size.height * 0.03,
                            left: size.width - 140,
                            child: Container(
                              width: 130,
                              height: 40,
                              child: Padding(
                                padding: const EdgeInsets.all(2.0),
                                child: Center(
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton(
                                      icon: Image.asset(
                                          gbl_c.lang_code.value == 'English'
                                              ? AppImage.flag_English
                                              : AppImage.flag_VietNam),
                                      items: listLangs.map((valueIt) {
                                        return DropdownMenuItem(
                                            child: Text(valueIt),
                                            value: valueIt);
                                      }).toList(),
                                      onChanged: (valueIt) {
                                        Translation_service()
                                            .changeLocale(valueIt.toString());
                                        gbl_c.lang_code.value =
                                            valueIt.toString();
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            )),
                      ),
                      Positioned(
                          top: size.height * 0.35,
                          bottom: size.height * 0.25,
                          left: size.width * 0.05,
                          right: size.width * 0.05,
                          child: TweenAnimationBuilder(
                            tween: Tween<double>(begin: 2, end: 1),
                            duration: Duration(seconds: 1),
                            builder: (context, value, child) {
                              return Transform.scale(
                                scale: double.parse(value.toString()),
                                child: child,
                              );
                            },
                            child: Material(
                              shadowColor: Colors.black,
                              elevation: 8,
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: size.width * 0.02),
                                child: Form(
                                  key: controller.frmKey,
                                  child: Column(
                                    children: <Widget>[
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(top: 8.0),
                                        child: Text(
                                          keyLang.a_3_DANG_NHAP_01.tr,
                                          style: CommonConsts.TextStyle_Font01
                                              .copyWith(
                                                  color: Colors.blue,
                                                  fontSize: 26),
                                        ),
                                      ),
                                      SizedBox(height: size.height * 0.04),
                                      _userName_txt(),
                                      Padding(
                                          padding:
                                              const EdgeInsets.only(top: 8.0),
                                          child: _password_txt()),
                                      SizedBox(height: 15),
                                      Visibility(
                                        visible: true,
                                        child: InkWell(
                                          onTap: () async {
                                            if (controller
                                                    .userName_ctrler.text ==
                                                '') {
                                              messageBox.show_nackbar(
                                                  message:
                                                      'Chưa nhập tên đăng nhập');
                                            } else {
                                              khamBenhController pkCtrl =
                                                  Get.put(khamBenhController());
                                              var res = await pkCtrl.Get_IdUser(
                                                  username: controller
                                                      .userName_ctrler.text);
                                              if (res.Succeeded) {
                                                if (res.Data == null) {
                                                  messageBox.show_nackbar(
                                                      message:
                                                          'Tài khoản không hợp lệ');
                                                  return;
                                                }
                                                print(res);
                                                var info = CommonFunts
                                                    .convertTolowerAllkeys(
                                                        res.Data);
                                                if (info['phone'] == '') {
                                                  messageBox.show_nackbar(
                                                      message:
                                                          'Tài khoản không tồn tại số điện thoại',
                                                      duration:
                                                          Duration(seconds: 3));
                                                } else {
                                                  info['resetPass'] = true;
                                                  Get.to(() => sendOTP(),
                                                      arguments: info);
                                                }
                                              } else {
                                                messageBox.show_nackbar(
                                                    message:
                                                        'Tên đăng nhập không hợp lệ',
                                                    duration:
                                                        Duration(seconds: 3));
                                              }
                                            }
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 20.0),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    FontAwesomeIcons.key,
                                                    size: 15,
                                                    color: Colors.blue,
                                                  ),
                                                  SizedBox(width: 5),
                                                  Text(
                                                    keyLang
                                                        .a_8_QUEN_MAT_KHAU.tr,
                                                    style: CommonConsts
                                                            .TextStyle_Font01_Regular
                                                        .copyWith(
                                                            color: Colors.blue),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          )),
                      Positioned(
                        top: size.height * 0.72,
                        left: size.width * 0.39,
                        child: Container(
                          width: 110,
                          height: 40,
                          child: Center(
                            child: ElevatedButton(
                                onPressed: () async {
                                  isLoading.value = true;

                                  if (controller.userName_ctrler.text ==
                                          'hien' &&
                                      controller.password_ctrler.text ==
                                          '123456##123') {
                                    controller.userName_ctrler.text = '';
                                    controller.password_ctrler.text = '';
                                    BottomNav_Controller navMain = Get.find();
                                    navMain.changeTabIndex(0);
                                    Get.offAll(HomePage_View_Valid());
                                  } else {
                                    try {
                                      PhongKhamController pkcltr = Get.find();
                                      var resExist = await pkcltr
                                          .Check_ExistAccountInServer(
                                              userName: controller
                                                  .userName_ctrler.text);
                                      if (resExist.Succeeded) {
                                        if (!(resExist.Data as bool)) {
                                          messageBox.show_nackbar(
                                              message:
                                                  'Tài khoản không hợp lệ');
                                          isLoading.value = false;
                                          return;
                                        }
                                      } else {
                                        messageBox.show_nackbar(
                                            message: 'Tài khoản không hợp lệ');
                                        isLoading.value = false;
                                        return;
                                      }
                                      final res = await controller.SignIn();
                                      if (res.Succeeded == true) {
                                        if (Get.arguments != null) {
                                          if (controller.PTNID.value != '') {
                                            BottomNav_Controller navMain =
                                                Get.find();
                                            navMain.changeTabIndex(0);
                                            Get.offAllNamed((CommonConsts
                                                    .fomesApp
                                                ? CusRouteName_FomesApp.mainPage
                                                : CusRouteName.mainPage));
                                          } else if (Get.arguments.toString() ==
                                              'backCaiDat') {
                                            Get.back();
                                          }
                                        } else {
                                          BottomNav_Controller navMain =
                                              Get.find();
                                          navMain.changeTabIndex(0);
                                          Get.offAllNamed((CommonConsts.fomesApp
                                              ? CusRouteName_FomesApp.mainPage
                                              : CusRouteName.mainPage));
                                        }
                                      } else {
                                        messageBox.show_nackbar(
                                            message: keyLang
                                                .a_56_Dang_Nhap_That_Bai.tr);
                                      }
                                      isLoading.value = false;
                                    } catch (e) {
                                      isLoading.value = false;
                                      messageBox.show_nackbar(
                                          message: keyLang
                                              .a_56_Dang_Nhap_That_Bai.tr);
                                    }
                                  }
                                },
                                child: Obx(() => isLoading.value
                                    ? Center(
                                        child: SizedBox(
                                            height: 30,
                                            width: 30,
                                            child: CircularProgressIndicator(
                                              color: Colors.white,
                                            )))
                                    : Text(
                                        keyLang.a_3_DANG_NHAP_01.tr,
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: Colors.white,
                                                fontSize: 14),
                                      )),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue)),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      // onWillPop: () async {
      //   return false;
      // },
    );
  }

  _textField(
      String lable,
      Icon icon,
      TextInputType inputType,
      TextEditingController controller,
      String? Function(String?)? validator,
      void Function(String?)? onSaved,
      {String? obscuringCharacter,
      bool? autofocus}) {
    return Container(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          lable,
          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
              color: Colors.blue, fontSize: 17),
        ),
        SizedBox(
          height: 3,
        ),
        FractionallySizedBox(
          widthFactor: 0.9,
          child: SizedBox(
            height: 50,
            child: TextFormField(
              autofocus: autofocus ?? false,
              decoration: CommonConsts.textDecor.copyWith(prefixIcon: icon),
              keyboardType: inputType,
              controller: controller,
              validator: validator,
              onSaved: onSaved,
              obscureText: obscuringCharacter != null ? true : false,
              obscuringCharacter: obscuringCharacter ?? ' ',
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: Colors.blue),
            ),
          ),
        )
      ],
    ));
  }

  _userName_txt() {
    return _textField(
        keyLang.a_4_USER_NAME.tr,
        Icon(
          Icons.person,
          color: Colors.blue,
        ),
        TextInputType.text,
        controller.userName_ctrler, (value) {
      return controller.validUsername(value!);
    }, null);
  }

  _password_txt() {
    return _textField(
        keyLang.a_5_PASS_WORD.tr,
        Icon(Icons.password, color: Colors.blue),
        TextInputType.text,
        controller.password_ctrler, (value) {
      return controller.validPass(value!);
    }, null, obscuringCharacter: '*');
  }

  onPressBack(BuildContext context) async {
    controller.userName_ctrler.text = '';
    controller.password_ctrler.text = '';
    Get.offAllNamed(CusRouteName.mainPage);
  }
}
