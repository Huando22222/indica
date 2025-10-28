import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:get/get.dart';

class viewImageAvatar_View extends StatelessWidget {
  const viewImageAvatar_View({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonConsts.appBarTemplate(title: 'Xem ảnh'),
      body: Get.arguments[0] != ''
          ? CommonFunts.imageFromBase64String_sta(Get.arguments[0])
          : Image.file(
              File(Get.arguments[1]),
            ),
    );
  }
}
