import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Models/IdUser/infoRegister.dart';
import 'package:fomes_mobile/Services/Repo/SignUp/SignUp_repoImpl.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/state_manager.dart';
import 'package:get/utils.dart';

class SignUp_Controller extends GetxController {
  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();

  late SignUp_repoImpl sigUp_impl = SignUp_repoImpl();
  late TextEditingController hoten_ctrler,
      dien_thoai_ctrler,
      ten_dang_nhap_ctrler,
      mat_khau_ctrler,
      nhap_lai_mat_khau,
      email_ctrler;

  infoRegister user = new infoRegister();

  @override
  void onInit() {
    super.onInit();
    hoten_ctrler = TextEditingController();
    dien_thoai_ctrler = TextEditingController();
    ten_dang_nhap_ctrler = TextEditingController();
    mat_khau_ctrler = TextEditingController();
    nhap_lai_mat_khau = TextEditingController();
    email_ctrler = TextEditingController();
    sigUp_impl.initSignUp();
  }

  @override
  void onClose() {
    hoten_ctrler.dispose();
    dien_thoai_ctrler.dispose();
    ten_dang_nhap_ctrler.dispose();
    mat_khau_ctrler.dispose();
    nhap_lai_mat_khau.dispose();
    email_ctrler.dispose();
  }

  String? validPhone(String value) {
    if (!GetUtils.isPhoneNumber(value)) return "Điện thoại không hợp lệ";
    return null;
  }

  String? validEmail(String value) {
    if (value == '') return null;
    if (!GetUtils.isEmail(value)) return "Email không hợp lệ";
    return null;
  }

  String? validUsername(String value) {
    if (!GetUtils.isUsername(value)) return "Tên đăng nhập không hợp lệ";
    return null;
  }

  String? validPass(String value) {
    if (value.length < 6) return "Mật khẩu tối thiểu 6 ký tự";
    return null;
  }

  Future<bool> SignUp() async {
    var isValid = frmKey.currentState!.validate();
    if (mat_khau_ctrler.text != nhap_lai_mat_khau.text) {
      isValid = false;
      // messageBox.default_alert(
      //     title: keyLang.a_53_Thong_Bao.tr,
      //     Content: Text(keyLang.a_58_Mat_khau_khong_khop.tr));
      messageBox.show_nackbar(
          message: keyLang.a_58_Mat_khau_khong_khop.tr,
          iconwarning: Icon(
            FontAwesomeIcons.triangleExclamation,
            color: Colors.red,
          ));
      return false;
    }

    if (!isValid)
      return (false);
    else {
      frmKey.currentState!.save();
      var result = await sigUp_impl.register_fomes(user);
      if (result.Succeeded) {
        //Get.offNamed(CusRouteName.dangNhap);

        return true;
      } else {
        // messageBox.default_alert(
        //     title: keyLang.a_53_Thong_Bao.tr, Content: Text(result.Message!));
        messageBox.show_nackbar(
            message: result.Message!,
            iconwarning: Icon(
              FontAwesomeIcons.triangleExclamation,
              color: Colors.red,
            ));
        return false;
      }
    }
  }

  Future<String> GetToken() async {
    try {
      var result = await sigUp_impl.GenerateJWToken_NotSignIn();
      if (result.Succeeded) return result.Data;
    } catch (e) {}
    return '';
  }
}
