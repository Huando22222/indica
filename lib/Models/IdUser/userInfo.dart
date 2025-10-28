import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class infoUser {
  final avatarPath = ''.obs;
  final avatarImg = ''.obs;
  final TextEditingController txt_username = TextEditingController();
  final TextEditingController txt_FullName = TextEditingController();
  final TextEditingController txt_DayOfBirth = TextEditingController();
  final Sex = ''.obs;
  final married = 0.obs;
  final phone = ''.obs;
  final TextEditingController txt_Phone = TextEditingController();
  final TextEditingController txt_Email = TextEditingController();
  final TextEditingController txt_Address = TextEditingController();
  final countryid = ''.obs;
  final provinceId = ''.obs;
  final provinceName = ''.obs;
  final districtId = ''.obs;
  final districtName = ''.obs;
  final wardId = ''.obs;
  final wardName = ''.obs;
  final topVl_fullName = 0.0.obs;
  final topVl_DayOfBirth = 0.0.obs;
  final topVl_Sex = 0.0.obs;
  final topVl_Married = 0.0.obs;
  final topVl_Phone = 0.0.obs;
  final topVl_Email = 0.0.obs;
  final topVl_Adress = 0.0.obs;
  final topVl_Province = 0.0.obs;
  final topVl_District = 0.0.obs;
  final topVl_Ward = 0.0.obs;
  final maskDayOfBirth = new MaskTextInputFormatter(
      mask: '##/##/####',
      filter: {'#': RegExp(r'[0-9]')},
      type: MaskAutoCompletionType.lazy);

  String? vl_FullName(String value) {
    if (value == '') {
      Future.delayed(Duration.zero, () {
        topVl_fullName.value = 15;
      });
      return 'Họ tên không được rỗng';
    }
    Future.delayed(Duration.zero, () {
      topVl_fullName.value = 0;
    });
    return null;
  }

  String? vl_DayOfBirth(String value) {
    if (value == '') {
      Future.delayed(Duration.zero, () {
        topVl_DayOfBirth.value = 15.0;
      });
      return 'Ngày sinh không được rỗng';
    }
    final regBirth = RegExp(
        r'^(0[1-9]|[1-9]|[12][0-9]|3[01])[/](0[1-9]|[1-9]|1[012])[- /.](19|20)\d\d$');
    // final regBirth = RegExp(
    //     r"^(?:(?:31(\/|-|\.)(?:0?[13578]|1[02]|(?:Jan|Mar|May|Jul|Aug|Oct|Dec)))\1|(?:(?:29|30)(\/|-|\.)(?:0?[1,3-9]|1[0-2]|(?:Jan|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec))\2))(?:(?:1[6-9]|[2-9]\d)?\d{2})$|^(?:29(\/|-|\.)(?:0?2|(?:Feb))\3(?:(?:(?:1[6-9]|[2-9]\d)?(?:0[48]|[2468][048]|[13579][26])|(?:(?:16|[2468][048]|[3579][26])00))))$|^(?:0?[1-9]|1\d|2[0-8])(\/|-|\.)(?:(?:0?[1-9]|(?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep))|(?:1[0-2]|(?:Oct|Nov|Dec)))\4(?:(?:1[6-9]|[2-9]\d)?\d{2})$");
    if (regBirth.allMatches(value).isEmpty) {
      Future.delayed(Duration.zero, () {
        topVl_DayOfBirth.value = 15.0;
      });
      return 'Ngày sinh không hợp lệ, định dạng dd/MM/yyy, năm sinh từ 1900';
    }
    Future.delayed(Duration.zero, () {
      topVl_DayOfBirth.value = 0.0;
    });
    return null;
  }

  String? vl_Sex(String value) {
    if (value == '') {
      return 'Chưa chọn giới tính';
    }
    return null;
  }

  String? vl_Phone(String value) {
    if (value == '') {
      Future.delayed(Duration.zero, () {
        topVl_Phone.value = 15.0;
      });
      return 'Điện thoại không được rỗng';
    }
    if (!GetUtils.isPhoneNumber(value)) {
      Future.delayed(Duration.zero, () {
        topVl_Phone.value = 15.0;
      });
      return 'Điện thoại không hợp lệ';
    }
    Future.delayed(Duration.zero, () {
      topVl_Phone.value = 0.0;
    });
    return null;
  }

  String? vl_email(String value) {
    if (value == '') {
      Future.delayed(Duration.zero, () {
        topVl_Email.value = 15.0;
      });
      return 'Email không được rỗng';
    }
    if (!GetUtils.isEmail(value)) {
      Future.delayed(Duration.zero, () {
        topVl_Email.value = 15.0;
      });
      return 'Email không hợp lệ';
    }
    Future.delayed(Duration.zero, () {
      topVl_Email.value = 0.0;
    });
    return null;
  }

  String? vl_Address(String value) {
    if (value == '') {
      Future.delayed(Duration.zero, () {
        topVl_Adress.value = 15.0;
      });
      return 'Địa chỉ không được rỗng';
    }
    Future.delayed(Duration.zero, () {
      topVl_Adress.value = 0.0;
    });
    return null;
  }
}
