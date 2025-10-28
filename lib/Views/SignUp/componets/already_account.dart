import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';

import 'package:get/get.dart';

class already_account extends StatelessWidget {
  const already_account({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(keyLang.a_26_BAN_DA_CO_TAI_KHOAN.tr,
            style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                color: Colors.yellow,
                fontStyle: FontStyle.italic,
                fontSize: 15)),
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
