import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Views/TemplateUI/decoration_.dart';
import 'package:fomes_mobile/Views/TemplateUI/headerBar.dart';
import 'package:get/get.dart';

import 'dialog_UI.dart';

class messageBox {
  //typeIconwarning
  static show_nackbar(
      {required message,
      Icon? iconwarning,
      SnackPosition? position,
      bool? showProgressIndicator,
      Duration? duration}) {
    try {
      Get.snackbar(keyLang.a_53_Thong_Bao.tr, '',
          snackStyle: SnackStyle.FLOATING,
          messageText: Text(message,
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: CommonConsts.prkColor)),
          titleText: Text(
            keyLang.a_53_Thong_Bao.tr,
            style: CommonConsts.TextStyle_Font01.copyWith(
                color: CommonConsts.prkColor),
          ),
          icon: iconwarning ?? TypeIconWarning.warning,
          duration: duration ?? Duration(milliseconds: 1200),
          backgroundColor:
              TypeIconWarning.info == (iconwarning ?? TypeIconWarning.warning)
                  ? Color.fromARGB(255, 168, 236, 186)
                  : (TypeIconWarning.warning ==
                          (iconwarning ?? TypeIconWarning.warning)
                      ? Colors.amber.shade200
                      : Colors.red.shade200),
          snackPosition: position ?? SnackPosition.TOP,
          showProgressIndicator: showProgressIndicator);
    } catch (e) {
      print(e);
    }
  }

  static default_alert1(
      {required String title, required Widget Content, TextStyle? titleStyle}) {
    Get.defaultDialog(
        title: title,
        titleStyle: titleStyle ??
            CommonConsts.TextStyle_Font01.copyWith(
                color: CommonConsts.prkColor),
        content: Content,
        confirm: ElevatedButton(
          child: Text('OK'),
          onPressed: () => Get.back(),
        ));
  }

  static default_YesNoAlert(
      {required String title,
      required Widget Content,
      required YesClick(),
      required NoClick(),
      TextStyle? titleStyle}) {
    Get.defaultDialog(
        titleStyle: titleStyle,
        title: title,
        content: Content,
        confirm: ElevatedButton(
          child: Text('Yes'),
          onPressed: YesClick,
        ),
        cancel: ElevatedButton(
          child: Text('No'),
          onPressed: NoClick,
        ));
  }

  static messageBox_alert(BuildContext context,
      {required String message, double? height}) {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) =>
            dialog_UI(child: _buildAlert(message: message, height: height)));
    return Container();
  }

  static _buildAlert({required String message, double? height}) {
    var seconds = 3;
    Timer.periodic(Duration(seconds: 1), (_) {
      seconds--;
      if (seconds == 0) Get.back();
    });
    return Container(
      width: Get.width * 0.8,
      height: height ?? Get.height * 0.2,
      decoration: decoration_.decorRectangle(Colors.white),
      child: Column(
        children: [
          headerBar(
            lable: Text(keyLang.a_53_Thong_Bao.tr),
          ),
          Expanded(child: Text(message)),
          ElevatedButton(
              onPressed: () {
                Get.back();
              },
              child: Text(keyLang.a_54_Dong_lai.tr))
        ],
      ),
    );
  }
}
