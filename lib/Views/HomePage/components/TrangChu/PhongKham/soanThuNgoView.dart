import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:zefyrka/zefyrka.dart';

class soanThuNgo_View extends GetView<PhongKhamController> {
  soanThuNgo_View({Key? key}) : super(key: key);
  final ctrler = ZefyrController().obs;
  @override
  Widget build(BuildContext context) {
    var keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    //Get.put(PhongKhamController());
    if (Get.arguments != null) {
      ctrler.value = ZefyrController(Get.arguments);
    }
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: Center(
            child: Text(
          keyLang.a_63_Soan_thu_ngo.tr,
          style: CommonConsts.TextStyle_Font01.copyWith(
              color: Colors.white, fontSize: 22),
        )),
        actions: [
          IconButton(
              onPressed: () async {
                // var result = await controller.Update_Introduce(
                //     NotusToHTML.getHtmlFromNotus(ctrler.document).toString());
                CommonConsts.showWaitData(keyLang.a_71_Cap_nhat_du_lieu.tr);
                var result = await controller.Update_Introduce(
                    jsonEncode(ctrler.value.document));
                CommonConsts.showdismiss();
                if (result.Succeeded) {
                  messageBox.show_nackbar(
                      message: 'Cập nhật thành công',
                      iconwarning: TypeIconWarning.info);
                }
              },
              icon: Icon(
                FontAwesomeIcons.floppyDisk,
                size: 30,
              ))
        ],
      ),
      body: Column(children: [
        ZefyrToolbar.basic(
          controller: ctrler.value,
          hideHeadingStyle: true,
          hideCodeBlock: true,
          hideLink: true,
          hideHorizontalRule: true,
        ),
        Expanded(
          child: ListView(
            // reverse: true,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              ZefyrEditor(
                  maxHeight: Get.height * 0.9,
                  minHeight: (Get.height * 0.8) - keyboardHeight,
                  controller: ctrler.value),
            ],
          ),
        ),
      ]),
    ));
  }
}
