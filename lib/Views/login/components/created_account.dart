import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SignUp/SingUp_Controller.dart';
import 'package:get/get.dart';

class rowCreateAccount extends StatelessWidget {
  const rowCreateAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(keyLang.a_9_BAN_CHUA_CO_TAI_KHOAN.tr,
            style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                color: Colors.blue, fontWeight: FontWeight.normal)),
        TextButton(
            onPressed: () {
              if (!Get.isRegistered<SignUp_Controller>())
                Get.put(SignUp_Controller());
              Get.toNamed(CusRouteName.dangKyTaiKhoan);
            },
            child: Text(
              keyLang.a_6_DANG_KY.tr,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.blue, fontStyle: FontStyle.italic),
            )),
        // TextButton(
        //     onPressed: () {
        //       Get.back();
        //     },
        //     child: Text(
        //       'Bỏ qua',
        //       style: CommonConsts.TextStyle_Font01.copyWith(
        //           color: Colors.blue, fontStyle: FontStyle.italic),
        //     ))
      ],
    );
  }
}
