import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class xemNoiDungTuVan extends StatelessWidget {
  xemNoiDungTuVan({Key? key}) : super(key: key);
  final pdfFlePath = ''.obs;
  final initRatingScore = 0.0.obs;
  khamBenhController kbcltr = Get.find();
  loadTuVan() async {
    if (Get.arguments != null) {
      CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
      var res = await kbcltr.GetList_ContentConsultant(
          dclsid: Get.arguments['dclsid']);
      if (res.Succeeded) {
        var data = CommonFunts.TolowerAllkeys(res.Data);
        final directory = await getApplicationDocumentsDirectory();
        final file = File('${directory.path}/xemTuVan.pdf');
        if (await file.exists()) {
          file.delete();
        }
        await file.writeAsBytes(base64Decode(data[0]['cont_pdf']));
        pdfFlePath.value = file.path;
        initRatingScore.value = data[0]['ratingscore'] == null
            ? 0.0
            : CommonFunts.toDouble(data[0]['ratingscore'].toString());
      }
    }
    CommonConsts.showdismiss();
  }

  String path() {
    return pdfFlePath.value;
  }

  @override
  Widget build(BuildContext context) {
    loadTuVan();
    return SafeArea(
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: Get.arguments['dclsname']),
        body: Column(
          children: [
            Expanded(
                child: Obx(() => Container(
                      child: pdfFlePath.value != ''
                          ? SfPdfViewer.file(File(path()))
                          : Center(),
                    ))),
            Container(
              height: 50,
              child: Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  textTemplate(title: 'Đánh giá', fontsize: 16),
                  SizedBox(
                    width: 10,
                  ),
                  Obx(() => RatingBar(
                        initialRating: initRatingScore.value,
                        maxRating: 5,
                        ratingWidget: RatingWidget(
                          full: Icon(
                            Icons.star,
                            color: Color.fromARGB(255, 3, 113, 12),
                          ),
                          half: Icon(
                            Icons.star,
                            color: Color.fromARGB(255, 79, 190, 88),
                          ),
                          empty: Icon(
                            Icons.star,
                            color: Color.fromARGB(255, 79, 190, 88),
                          ),
                        ),
                        direction: Axis.horizontal,
                        onRatingUpdate: (value) async {
                          var res = await kbcltr.Commit_TPI005(
                              dclsid: Get.arguments['dclsid'],
                              ratingscore: value);
                          if (!res.Succeeded) {
                            Get.arguments['ratingscore'] = value;
                            messageBox.show_nackbar(
                                message: 'Đánh giá không thành công');
                          }
                        },
                      ))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
