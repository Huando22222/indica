import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:get/get.dart';

import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class resultSameKinhLac_View extends StatelessWidget {
  resultSameKinhLac_View({Key? key}) : super(key: key);

  final utils = CommonFunts();
  final pdfFlePath = ''.obs;
  getAllSameResult() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    //Patient_Controler ptCtrl = Get.find();
    await downloadAndSavePdf(Get.arguments['regserid'], Get.arguments['serid']);

    CommonConsts.showdismiss();
  }

  Future<String> downloadAndSavePdf(String regserId, String serid) async {
    SignIn_Controller sign = Get.find();
    try {
      if (Get.arguments != null) {
        final directory = await getApplicationDocumentsDirectory();
        final file = File('${directory.path}/sameReskinhlac_$regserId.pdf');
        if (await file.exists()) {
          file.delete();
        }
        if (!Get.isRegistered<Patient_Controler>())
          Get.put(Patient_Controler());
        Patient_Controler pkCtrl = Get.find();
        var res = sign.roles.contains(Roles.Guest)
            ? await pkCtrl.Get_ResultSameKinhLac(serid: serid)
            : await pkCtrl.Get_ResultSameKinhLacByPTNID(
                ptnid: Get.arguments['ptnid'], serid: serid);

        if (res.Data != null) {
          await file.writeAsBytes(base64Decode(res.Data));
          pdfFlePath.value = file.path;
        } else {
          pdfFlePath.value = '';
        }
      }
    } catch (e) {
      print('err kinh lac: ' + e.toString());
      pdfFlePath.value = '';
    }

    return pdfFlePath.value;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            keyLang.a_100_KetQua.tr + ' tương tự',
            style: CommonConsts.TextStyle_Font01.copyWith(
                color: Colors.white, fontSize: 22),
          ),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Expanded(
              child: FutureBuilder(
                  future: getAllSameResult(),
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
                      if (pdfFlePath.value != '') {
                        return Container(
                          child: SfPdfViewer.file(File(pdfFlePath.value)),
                        );
                      } else {
                        return Center(
                            child: Text(
                          "Chưa có kết quả",
                          style: CommonConsts.TextStyle_Font01,
                        ));
                      }

                      // SingleChildScrollView(
                      //   child: Column(
                      //     children: [
                      //       for (int i = 0; i < listPath.length; i++)
                      //         _buildSameResult(listPath[i].toString())
                      //     ],
                      //   ),
                      // );
                    }
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
