import 'package:flutter/material.dart';

import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/OTP/verifyOTP.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';

class sendOTP extends StatelessWidget {
  sendOTP({Key? key}) : super(key: key);
  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();
  final txt_CountryCode = TextEditingController(text: '+84');
  final txt_phonenumner = TextEditingController();
  final infoUser = {}.obs;
  @override
  Widget build(BuildContext context) {
    if (Get.arguments != null) {
      infoUser.value = (Get.arguments as Map);
      String phone = infoUser['phonenumber'] ?? '';
      if (phone.length > 0) {
        if (phone.substring(0, 1) == '0') {
          phone = phone.substring(1);
        }
      }

      txt_phonenumner.text = phone;
    }
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Column(
          children: [
            Container(
              decoration: CommonConsts.decorAppbar,
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  textTemplate(
                      title: infoUser.containsKey('resetPass')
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
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    child: Flexible(
                        flex: 2,
                        child: Column(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: 15.0, bottom: 10),
                              child: textTemplate(
                                  title: 'Số điện thoại nhận mã xác thực OTP',
                                  fontsize: 16),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 5.0, left: 30.0, right: 30.0),
                              child: SizedBox(
                                height: 60,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      child: TextField(
                                        controller: txt_CountryCode,
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: CommonConsts.prkColor,
                                                fontSize: 20),
                                        readOnly: true,
                                        decoration:
                                            CommonConsts.decor_borderTextField,
                                      ),
                                      width: 60,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Form(
                                        key: frmKey,
                                        child: TextFormField(
                                          validator: (value) {
                                            if (value == '')
                                              return 'Nhập số điện thoại';
                                          },
                                          maxLength: 9,
                                          readOnly:
                                              infoUser.containsKey('resetPass')
                                                  ? true
                                                  : false,
                                          controller: txt_phonenumner,
                                          keyboardType: TextInputType.number,
                                          style: CommonConsts
                                                  .TextStyle_Font01_Regular
                                              .copyWith(
                                                  color: CommonConsts.prkColor,
                                                  fontSize: 20),
                                          decoration: CommonConsts
                                              .decor_borderTextField
                                              .copyWith(counterText: ''),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 45,
                                  child: OutlinedButton(
                                    style: CommonConsts.buttonOutlineStyle
                                        .copyWith(
                                            side:
                                                MaterialStateProperty.all(
                                                    BorderSide(
                                                        width: 1.5,
                                                        color: Colors.orange)),
                                            backgroundColor:
                                                MaterialStateProperty.all(
                                                    Colors.orange)),
                                    onPressed: () async {
                                      var isValid =
                                          frmKey.currentState!.validate();
                                      if (isValid) {
                                        FocusManager.instance.primaryFocus!
                                            .unfocus();
                                        Patient_Controler kbCltr = Get.find();
                                        var res = await kbCltr.SendOTP(
                                            phone: txt_phonenumner.text,
                                            username: infoUser['username']);
                                        if (res.Succeeded) {
                                          Get.to(() => verifyOTP(), arguments: {
                                            'phone': txt_phonenumner.text,
                                            'infoActive': Get.arguments,
                                            'hash': CommonFunts
                                                .convertTolowerAllkeys(res.Data)
                                          });
                                        } else
                                          messageBox.show_nackbar(
                                              message: 'Gửi OTP thấp bại');
                                      }
                                    },
                                    child: textTemplate(
                                        title: 'Gửi tin nhắn',
                                        color: Colors.white,
                                        fontsize: 16),
                                  ),
                                )
                              ],
                            )
                          ],
                        )),
                  ),
                  Spacer(flex: 3),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
