import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';

class changePassDefault extends StatelessWidget {
  changePassDefault({Key? key}) : super(key: key);
  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();
  final txtCurPass = TextEditingController();
  final txtPass = TextEditingController();
  final txtRetypePass = TextEditingController();
  late String username = '';
  late bool changePass = false;
  Patient_Controler kbCltr = Get.find();
  SignIn_Controller sign = Get.find();
  @override
  Widget build(BuildContext context) {
    if (Get.arguments != null)
      username = Get.arguments;
    else {
      changePass = true;
      username = sign.Username.value;
    }

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          reverse: true,
          child: Container(
            height: Get.height * 0.7,
            child: Column(
              children: [
                Container(
                  decoration: CommonConsts.decorAppbar,
                  height: 50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      textTemplate(
                          title:
                              changePass ? 'Thay đổi mật khẩu' : 'Đặt mật khẩu',
                          fontsize: 25,
                          color: Colors.white)
                    ],
                  ),
                ),
                Expanded(
                    child: Form(
                  key: frmKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: Get.height * 0.08,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                              width: 300,
                              child: textTemplate(
                                  title: 'Tên đăng nhập:  $username',
                                  fontsize: 16)),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Visibility(
                        visible: changePass,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                                width: 100,
                                child: textTemplate(
                                    title: 'Mật khẩu hiện tại:', fontsize: 16)),
                            SizedBox(
                                width: 200,
                                height: 50,
                                child: TextFormField(
                                  style: CommonConsts.TextStyle_Font01_Regular
                                      .copyWith(color: CommonConsts.prkColor),
                                  obscuringCharacter: '*',
                                  obscureText: true,
                                  controller: txtCurPass,
                                  decoration:
                                      CommonConsts.decor_borderTextField,
                                  validator: ((value) {
                                    if (value! != sign.Password.value)
                                      return 'Mật khẩu hiện tại không đúng';
                                  }),
                                ))
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                              width: 100,
                              child: textTemplate(
                                  title: 'Mật khẩu:', fontsize: 16)),
                          SizedBox(
                              width: 200,
                              height: 50,
                              child: TextFormField(
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(color: CommonConsts.prkColor),
                                obscuringCharacter: '*',
                                obscureText: true,
                                controller: txtPass,
                                decoration: CommonConsts.decor_borderTextField,
                                validator: ((value) {
                                  if (value!.length < 6)
                                    return 'Mật khẩu tối thiểu 6 ký tự';
                                }),
                              ))
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                              width: 100,
                              child: textTemplate(
                                  title: 'Nhập lại mật khẩu:', fontsize: 16)),
                          SizedBox(
                              width: 200,
                              height: 50,
                              child: TextFormField(
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(color: CommonConsts.prkColor),
                                obscuringCharacter: '*',
                                obscureText: true,
                                controller: txtRetypePass,
                                decoration: CommonConsts.decor_borderTextField,
                                validator: (value) {
                                  if (value! != txtPass.text) {
                                    return 'Mật khẩu không khớp';
                                  }
                                },
                              ))
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 120,
                            child: OutlinedButton(
                                style: CommonConsts.buttonOutlineStyle.copyWith(
                                    side: MaterialStateProperty.all(BorderSide(
                                        width: 1.5, color: Colors.orange)),
                                    backgroundColor: MaterialStateProperty.all(
                                        Colors.orange)),
                                onPressed: () async {
                                  FocusManager.instance.primaryFocus!.unfocus();
                                  if (username == '') {
                                    messageBox.show_nackbar(
                                        message:
                                            'Chưa tồn tại tài khoản kích hoạt');
                                    return;
                                  }
                                  var valid = frmKey.currentState!.validate();
                                  if (valid) {
                                    //đổi mật khẩu
                                    CommonConsts.showWaitData(
                                        'Đang cập nhật dữ liệu');
                                    var res = await kbCltr.UpdatePassword(
                                        username: username, pass: txtPass.text);
                                    if (res.Succeeded) {
                                      SignIn_Controller sign = Get.find();
                                      var resSign = await sign.SignIn_Active(
                                          username: username,
                                          pass: txtPass.text);
                                      if (resSign.Succeeded) {
                                        messageBox.show_nackbar(
                                            message:
                                                'Thay đổi mật khẩu thành công',
                                            iconwarning: TypeIconWarning.info);
                                        CommonConsts.showdismiss();
                                        BottomNav_Controller navMain =
                                            Get.find();
                                        navMain.changeTabIndex(0);
                                        Get.offAllNamed(
                                            (CusRouteName.mainPage));
                                      }
                                    } else {
                                      CommonConsts.showdismiss();
                                      messageBox.show_nackbar(
                                          message: 'Không tạo được mật khẩu');
                                    }
                                  }
                                },
                                child: textTemplate(
                                    title: 'Xác nhận',
                                    color: Colors.white,
                                    fontsize: 16)),
                          ),
                          SizedBox(width: 30),
                          SizedBox(
                            width: 120,
                            child: OutlinedButton(
                              style: CommonConsts.buttonOutlineStyle.copyWith(
                                  side: MaterialStateProperty.all(BorderSide(
                                      width: 1.5, color: Colors.orange)),
                                  backgroundColor:
                                      MaterialStateProperty.all(Colors.orange)),
                              onPressed: () {
                                Get.back();
                              },
                              child: textTemplate(
                                  title: 'Bỏ qua',
                                  color: Colors.white,
                                  fontsize: 16),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
