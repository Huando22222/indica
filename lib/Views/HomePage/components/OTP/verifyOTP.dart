import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/OTP/changePassDefault.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';

class verifyOTP extends StatelessWidget {
  verifyOTP({Key? key}) : super(key: key);
  final txt_OTP1 = TextEditingController();
  final txt_OTP2 = TextEditingController();
  final txt_OTP3 = TextEditingController();
  final txt_OTP4 = TextEditingController();
  final txt_OTP5 = TextEditingController();
  final txt_OTP6 = TextEditingController();
  final focusOTP1 = FocusNode();
  final focusOTP2 = FocusNode();
  final focusOTP3 = FocusNode();
  final focusOTP4 = FocusNode();
  final focusOTP5 = FocusNode();
  final focusOTP6 = FocusNode();
  final durationTimer = 0.obs;
  late String phone = '';
  late String hash = '';
  late String userName = '';
  late String passActive = '';
  late String QR_code_Mock_AccountMobiWithAccountFomes = '';
  late bool resetPass = false;
  Patient_Controler kbCltr = Get.find();
  void durationInterval() {
    Timer.periodic(Duration(seconds: 1), (timer) {
      if (durationTimer < 180) {
        durationTimer.value = durationTimer.value + 1;
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    durationInterval();

    if (Get.arguments != null) {
      var infohash = Get.arguments['hash'];
      // String otp = infohash['otp'];
      // txt_OTP1.text = otp.substring(0, 1);
      // txt_OTP2.text = otp.substring(1, 2);
      // txt_OTP3.text = otp.substring(2, 3);
      // txt_OTP4.text = otp.substring(3, 4);
      // txt_OTP5.text = otp.substring(4, 5);
      // txt_OTP6.text = otp.substring(5, 6);

      hash = infohash['fullhash'];
      phone = Get.arguments['phone'];
      userName = Get.arguments['infoActive']['username'];
      passActive = Get.arguments['infoActive']['passactive'] ?? '';
      if ((Get.arguments['infoActive'] as Map)
          .containsKey('Mock_AccountMobiWithAccountFomes')) {
        QR_code_Mock_AccountMobiWithAccountFomes =
            Get.arguments['infoActive']['Mock_AccountMobiWithAccountFomes'];
      }
      if ((Get.arguments['infoActive'] as Map).containsKey('resetPass')) {
        resetPass = true;
      }
    }
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Container(
              decoration: CommonConsts.decorAppbar,
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  textTemplate(
                      title: resetPass
                          ? 'Lấy lại mật khẩu'
                          : 'Kích hoạt tài khoản',
                      fontsize: 25,
                      color: Colors.white)
                ],
              ),
            ),
            SizedBox(
              height: 50,
            ),
            Expanded(
                child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Center(
                    child: textTemplate(
                        textAlign: TextAlign.center,
                        fontsize: 16,
                        title:
                            'Mã OTP đã được gửi đến số điện thoại của Quý khách. Vui lòng nhập OTP xác nhận'),
                  ),
                ),
                wg_numberVerify(
                    txt_OTP1: txt_OTP1,
                    txt_OTP2: txt_OTP2,
                    txt_OTP3: txt_OTP3,
                    txt_OTP4: txt_OTP4,
                    txt_OTP5: txt_OTP5,
                    txt_OTP6: txt_OTP6),
                OutlinedButton(
                  style: CommonConsts.buttonOutlineStyle.copyWith(
                      side: MaterialStateProperty.all(
                          BorderSide(width: 1.5, color: Colors.orange)),
                      backgroundColor:
                          MaterialStateProperty.all(Colors.orange)),
                  onPressed: () async {
                    FocusManager.instance.primaryFocus!.unfocus();
                    if (durationTimer.value >= 180) {
                      messageBox.show_nackbar(
                          message: 'Đã quá thời gian chờ',
                          iconwarning: TypeIconWarning.warning,
                          duration: Duration(seconds: 3));
                      return;
                    }

                    String otp = txt_OTP1.text +
                        txt_OTP2.text +
                        txt_OTP3.text +
                        txt_OTP4.text +
                        txt_OTP5.text +
                        txt_OTP6.text;
                    var res = await kbCltr.VerifyOTP(
                        phone: phone, otp: otp, hash: hash);
                    if (res.Succeeded) {
                      if (QR_code_Mock_AccountMobiWithAccountFomes != '') {
                        Patient_Controler kbCltr = Get.find();
                        var res = await kbCltr.Mock_AccountMobiWithAccountFomes(
                            idfomes: QR_code_Mock_AccountMobiWithAccountFomes);
                        if (res.Succeeded) {
                          try {
                            SignIn_Controller sign = Get.find();
                            CommonConsts.showdismiss();
                            var res = await sign.SignIn_Active(
                                username: sign.Username.value,
                                pass: sign.Password.value);
                            if (res.Succeeded) {
                              messageBox.show_nackbar(
                                  message: 'Kết nối thành công',
                                  iconwarning: TypeIconWarning.info);
                              BottomNav_Controller navMain = Get.find();
                              navMain.changeTabIndex(0);
                              Get.offAllNamed(CusRouteName.mainPage);
                            }
                          } catch (e) {
                            print("error: " + e.toString());
                          }
                        } else {
                          messageBox.show_nackbar(
                              message: 'Kết nối tài khoản thất bại');
                          CommonConsts.showdismiss();
                        }
                      } else if (resetPass) {
                        //đăng nhập
                        //qua trang reset mật khẩu
                        Get.to(() => changePassDefault(), arguments: userName);
                      } else {
                        //đăng nhập
                        Get.to(() => changePassDefault(), arguments: userName);
                      }
                    } else
                      messageBox.show_nackbar(message: 'Kích hoạt thất bại');
                  },
                  child: textTemplate(
                      title: 'Xác nhận', color: Colors.white, fontsize: 16),
                ),
                Center(
                    child: Obx(
                  () => textTemplate(
                      textAlign: TextAlign.center,
                      fontsize: 16,
                      title: 'Hiệu lực còn lại ' +
                          durationTimer.value.toString() +
                          '/180s'),
                )),
                SizedBox(
                  height: 10,
                ),
                Center(
                  child: InkWell(
                    onTap: () async {
                      FocusManager.instance.primaryFocus!.unfocus();
                      var res = await kbCltr.SendOTP(phone: phone);
                      if (res.Succeeded) {
                        //thành công
                        durationTimer.value = 0;

                        var infohash =
                            CommonFunts.convertTolowerAllkeys(res.Data);
                        String otp = infohash['otp'];
                        txt_OTP1.text = otp.substring(0, 1);
                        txt_OTP2.text = otp.substring(1, 2);
                        txt_OTP3.text = otp.substring(2, 3);
                        txt_OTP4.text = otp.substring(3, 4);
                        txt_OTP5.text = otp.substring(4, 5);
                        txt_OTP6.text = otp.substring(5, 6);
                        hash = infohash['fullhash'];

                        durationInterval();
                      } else
                        messageBox.show_nackbar(message: 'Gửi OTP thấp bại');
                    },
                    child: textTemplate(
                        textAlign: TextAlign.center,
                        style: CommonConsts.TextStyle_Font01.copyWith(
                          color: Colors.orange,
                          fontSize: 16,
                        ),
                        fontsize: 16,
                        title: 'Gửi lại mã OTP'),
                  ),
                ),
              ],
            ))
          ],
        ),
      ),
    );
  }
}

class wg_numberVerify extends StatelessWidget {
  wg_numberVerify({
    Key? key,
    required this.txt_OTP1,
    required this.txt_OTP2,
    required this.txt_OTP3,
    required this.txt_OTP4,
    required this.txt_OTP5,
    required this.txt_OTP6,
  }) : super(key: key);

  final TextEditingController txt_OTP1;
  final TextEditingController txt_OTP2;
  final TextEditingController txt_OTP3;
  final TextEditingController txt_OTP4;
  final TextEditingController txt_OTP5;
  final TextEditingController txt_OTP6;

  final focusOTP1 = FocusNode();
  final focusOTP2 = FocusNode();
  final focusOTP3 = FocusNode();
  final focusOTP4 = FocusNode();
  final focusOTP5 = FocusNode();
  final focusOTP6 = FocusNode();
  @override
  Widget build(BuildContext context) {
    double width = 45;
    return Padding(
      padding: const EdgeInsets.all(15),
      child: SizedBox(
        height: 45,
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              width: width,
              child: txtPin(
                  controller: txt_OTP1,
                  focusNode: focusOTP1,
                  onChanged: (value) {
                    if (value != '') {
                      FocusScope.of(context).requestFocus(focusOTP2);
                    }
                  }),
            ),
            SizedBox(
              width: width,
              child: txtPin(
                  controller: txt_OTP2,
                  focusNode: focusOTP2,
                  onChanged: (value) {
                    if (value != '') {
                      FocusScope.of(context).requestFocus(focusOTP3);
                    }
                  }),
            ),
            SizedBox(
              width: width,
              child: txtPin(
                  controller: txt_OTP3,
                  focusNode: focusOTP3,
                  onChanged: (value) {
                    if (value != '') {
                      FocusScope.of(context).requestFocus(focusOTP4);
                    }
                  }),
            ),
            SizedBox(
              width: width,
              child: txtPin(
                  controller: txt_OTP4,
                  focusNode: focusOTP4,
                  onChanged: (value) {
                    if (value != '') {
                      FocusScope.of(context).requestFocus(focusOTP5);
                    }
                  }),
            ),
            SizedBox(
              width: width,
              child: txtPin(
                  controller: txt_OTP5,
                  focusNode: focusOTP5,
                  onChanged: (value) {
                    if (value != '') {
                      FocusScope.of(context).requestFocus(focusOTP6);
                    }
                  }),
            ),
            SizedBox(
              width: width,
              child: txtPin(controller: txt_OTP6, focusNode: focusOTP6),
            ),
          ],
        ),
      ),
    );
  }

  TextField txtPin(
      {required TextEditingController controller,
      Function(String)? onChanged,
      required FocusNode? focusNode}) {
    return TextField(
      focusNode: focusNode,
      onChanged: onChanged,
      textAlign: TextAlign.center,
      controller: controller,
      maxLength: 1,
      keyboardType: TextInputType.number,
      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
          color: CommonConsts.prkColor, fontSize: 20),
      decoration: CommonConsts.decor_borderTextField.copyWith(counterText: ''),
    );
  }
}
