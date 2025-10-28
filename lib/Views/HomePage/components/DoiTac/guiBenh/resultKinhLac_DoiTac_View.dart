import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultSameKinhLac_View.dart';
import 'package:get/get.dart';

import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class resultKinhLac_DoiTac_View extends StatelessWidget {
  resultKinhLac_DoiTac_View({Key? key}) : super(key: key);

  final utils = CommonFunts();
  final pdfFlePath = ''.obs;
  downloadAndSavePdf() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (Get.arguments != null) {
      String regserid = Get.arguments['regserid'];
      String regid = Get.arguments['regid'];
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/kinhlac_$regserid.pdf');
      if (await file.exists()) {
        //return file.path;
        file.delete();
      }
      print('path:' + file.path);
      if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
      Patient_Controler ptCtrl = Get.find();
      var res = await ptCtrl.Get_ResultKinhLacByRegid(
          regserid: regserid, regid: regid);
      if (res.Data != null) {
        await file.writeAsBytes(base64Decode(res.Data));
        pdfFlePath.value = file.path;
      } else {
        pdfFlePath.value = '';
      }
    }
    CommonConsts.showdismiss();
  }

  String path() {
    return pdfFlePath.value;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            title: Text(
              keyLang.a_100_KetQua.tr,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.white, fontSize: 22),
            ),
            centerTitle: true,
            actions: [
              // OutlinedButton(
              //     style: OutlinedButton.styleFrom(side: BorderSide.none),
              //     onPressed: () {
              //       print(Get.arguments);
              //       Get.to(() => resultSameKinhLac_View(),
              //           arguments: Get.arguments);
              //     },
              //     child: Icon(
              //       Icons.view_array_outlined,
              //       color: Colors.white,
              //     ))
            ],
          ),
          body: Column(
            children: [
              Expanded(
                  child: FutureBuilder(
                future: downloadAndSavePdf(),
                builder: (BuildContext context, AsyncSnapshot snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    // return Center(
                    //     child: const CircularProgressIndicator.adaptive());
                    return Text('');
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text('Error'),
                    );
                  } else {
                    if (pdfFlePath.value != '')
                      return Container(
                        child: SfPdfViewer.file(File(path())),
                      );
                    else
                      return Center(
                          child: Text(
                        "Chưa có kết quả",
                        style: CommonConsts.TextStyle_Font01,
                      ));
                  }
                },
              ))
            ],
          )),
    );
  }
}
