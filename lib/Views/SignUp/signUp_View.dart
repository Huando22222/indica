import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SignUp/SingUp_Controller.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class SingUp_View extends GetView<SignUp_Controller> {
  // final SignUp_Controller signUp = Get.put(SignUp_Controller());
  SingUp_View({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: Scaffold(
            appBar: AppBar(
              title: textTemplate(title: 'Đăng ký', color: Colors.white),
              centerTitle: true,
            ),
            //resizeToAvoidBottomInset: false,
            body: SingleChildScrollView(
              //reverse: true,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Container(
                width: Get.width,
                height: Get.height * 0.9,
                child: Stack(children: [
                  Center(
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 20),
                          width: Get.width * 0.9,
                          height: Get.height * 0.75,
                          decoration: _decorPanelDangKy(),
                          child: Column(
                            children: [
                              SizedBox(height: 10),
                              //_dangKy_lb(),
                              Form(
                                key: controller.frmKey,
                                autovalidateMode: AutovalidateMode.disabled,
                                child: Column(
                                  children: [
                                    // _hoten_txt(),
                                    // SizedBox(height: 5),
                                    _dienthoai_txt(),
                                    SizedBox(height: 5),
                                    _userName_txt(),
                                    SizedBox(height: 5),
                                    _password_txt(),
                                    SizedBox(height: 5),
                                    _retype_password_txt(),
                                    SizedBox(height: 5),
                                    _email_txt(),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        Spacer(),
                        _daCoTaiKhoan_widget()
                      ],
                    ),
                  ),
                  Positioned(
                      top: Get.height * 0.74,
                      left: Get.width * 0.39,
                      child: ElevatedButton(
                          onPressed: () async {
                            CommonConsts.showWaitData(
                                'Cập nhật thông tin tài khoản');
                            final res = await controller.SignUp();
                            if (res) {
                              Get.back();
                              CommonConsts.showdismiss();
                              messageBox.show_nackbar(
                                  message: 'Tạo tài khoản thành công',
                                  iconwarning: TypeIconWarning.info);
                            } else {
                              CommonConsts.showdismiss();
                              messageBox.show_nackbar(
                                  message: 'Tạo tài khoản thất bại',
                                  iconwarning: Icon(
                                    FontAwesomeIcons.triangleExclamation,
                                    color: Colors.red,
                                  ));
                            }
                          },
                          child: Text(
                            keyLang.a_6_DANG_KY.tr,
                            style: CommonConsts.TextStyle_Font01.copyWith(
                                color: Colors.white, fontSize: 15),
                          ))),
                ]),
              ),
            )),
      ),
    );
  }

  _textField(
      String lable,
      TextInputType inputType,
      TextEditingController controller,
      String? Function(String?)? validator,
      void Function(String?)? onSaved,
      {String? obscuringCharacter,
      Widget? hint}) {
    return Container(
        padding: const EdgeInsets.only(top: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              lable,
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: Colors.blue, fontSize: 17),
            ),
            Visibility(
                visible: hint == null ? false : true, child: hint ?? Text('')),
            SizedBox(
              height: 3,
            ),
            FractionallySizedBox(
              widthFactor: 0.9,
              child: SizedBox(
                height: 50,
                child: TextFormField(
                  decoration: CommonConsts.textDecor,
                  keyboardType: inputType,
                  controller: controller,
                  validator: validator,
                  onSaved: onSaved,
                  obscureText: obscuringCharacter != null ? true : false,
                  obscuringCharacter: obscuringCharacter ?? ' ',
                  style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                      color: Colors.blue, fontSize: 17),
                ),
              ),
            )
          ],
        ));
  }

  _decorPanelDangKy() {
    return BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1.0,
              spreadRadius: 2,
              offset: Offset(0, 2)),
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1.0,
              spreadRadius: 2,
              offset: Offset(2, 0)),
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1.0,
              spreadRadius: 1,
              offset: Offset(-2, 0)),
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1.0,
              spreadRadius: 1,
              offset: Offset(0, -2))
        ]);
  }

  _dangKy_lb() {
    return text_typ01(keyLang.a_6_DANG_KY.tr,
        textStyle: CommonConsts.TextStyle_Font01.copyWith(
            color: Colors.blue, fontSize: 24));
  }

  _userName_txt() {
    return _textField(keyLang.a_4_USER_NAME.tr, TextInputType.text,
        controller.ten_dang_nhap_ctrler, (value) {
      return controller.validUsername(value!);
    }, (value) {
      controller.user.userName = value!;
    },
        hint: const Text('(*)Không chứa ký tự đặc biệt, nhiều hơn 3 ký tự',
            style: TextStyle(
                color: Color.fromARGB(255, 32, 133, 36), fontSize: 12)));
  }

  _password_txt() {
    return _textField(keyLang.a_5_PASS_WORD.tr, TextInputType.text,
        controller.mat_khau_ctrler, (value) {
      return controller.validPass(value!);
    }, (value) {
      controller.user.passWord = value!;
    },
        obscuringCharacter: '*',
        hint: const Text('(*)Mật khẩu tối thiểu 6 ký tự',
            style: TextStyle(
                color: Color.fromARGB(255, 32, 133, 36), fontSize: 12)));
  }

  _retype_password_txt() {
    return _textField(keyLang.a_59_Nhap_lai_mat_khau.tr, TextInputType.text,
        controller.nhap_lai_mat_khau, (value) {
      return controller.validPass(value!);
    }, (value) {
      controller.user.confirmPassWord = value!;
    }, obscuringCharacter: '*');
  }

  _dienthoai_txt() {
    return _textField(keyLang.a_20_DIEN_THOAI.tr, TextInputType.phone,
        controller.dien_thoai_ctrler, (value) {
      return controller.validPhone(value!);
    }, (value) {
      controller.user.phoneNumber = value!;
    });
  }

  _email_txt() {
    return _textField(keyLang.a_21_EMAIL.tr, TextInputType.emailAddress,
        controller.email_ctrler, (value) {
      return controller.validEmail(value!);
    }, (value) {
      controller.user.email = value!;
    });
  }

  _daCoTaiKhoan_widget() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(keyLang.a_26_BAN_DA_CO_TAI_KHOAN.tr,
            style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                color: Colors.blue, fontSize: 15)),
        TextButton(
            onPressed: () {
              //Get.offNamed(CusRouteName.dangNhap);
              Get.back();
            },
            child: Text(
              keyLang.a_2_DANG_NHAP.tr,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.blue,
                  fontStyle: FontStyle.italic,
                  fontSize: 15),
            ))
      ],
    );
  }
}
