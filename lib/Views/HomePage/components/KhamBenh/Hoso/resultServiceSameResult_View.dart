import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:get/get.dart';

import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class resultServiceSameResult_View extends StatelessWidget {
  resultServiceSameResult_View({Key? key}) : super(key: key);

  final utils = CommonFunts();
  final listPath = [].obs;
  final numRes = 0.obs;
  final curNum = 0.obs;
  getAllSameResult() async {
    SignIn_Controller sign = Get.find();
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    curNum.value = 0;
    listPath.value = [];
    numRes.value = 0;
    Patient_Controler ptCtrl = Get.find();
    var res = sign.roles.contains(Roles.Guest)
        ? await ptCtrl.Get_ListExSameServicebyUserName(
            serid: Get.arguments['serid'])
        : await ptCtrl.Get_ListExSameServicebyPTNID(
            ptnid: Get.arguments['ptnid'], serid: Get.arguments['serid']);
    if (res.Succeeded) {
      var listSerid = CommonFunts.TolowerAllkeys(res.Data);
      numRes.value = listSerid.length;
      String path = await downloadAndSavePdf(
          listSerid[curNum.value]['regserid'].toString());
      if (path != '') {
        listPath.add(path);
        // print(listPath);
      }
      curNum.value++;
      CommonConsts.showdismiss();
      Global_Controller gbl_c =
          Get.find(tag: CommonConsts.tag_MainGlobal_Controller);
      if (listSerid.length > 1) {
        Timer.periodic(Duration(seconds: 3), (timer) async {
          if (curNum.value < numRes.value) {
            if (!gbl_c.isDisconnectServer.value) {
              path = await downloadAndSavePdf(
                  listSerid[curNum.value]['regserid'].toString());
              if (path != '') {
                listPath.add(path);
                curNum.value++;
              }
            }
          } else {
            // print('cancel timer result');
            timer.cancel();
          }
        });
      }
    }
  }

  Future<String> downloadAndSavePdf(String regserId) async {
    //CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    String pdfFlePath = '';
    if (Get.arguments != null) {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/result_$regserId.pdf');
      if (await file.exists()) {
        //return file.path;
        file.delete();
      }
      print('path:' + file.path);
      if (!Get.isRegistered<khamBenhController>())
        Get.put(khamBenhController());
      khamBenhController kbCtrl = Get.find();
      var res = await kbCtrl.Get_REP001(regserId: regserId);
      if (res.Data != null) {
        await file.writeAsBytes(base64Decode(res.Data));
        pdfFlePath = file.path;
      } else {
        pdfFlePath = '';
      }
    }
    //CommonConsts.showdismiss();
    return pdfFlePath;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          curNum.value = numRes.value = 0;
          return true;
        },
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
              Obx(
                () => Visibility(
                  visible: (curNum.value == numRes.value) ? false : true,
                  child: Container(
                    width: Get.width,
                    height: 50,
                    decoration: CommonConsts.decorIconMain(),
                    child: Center(
                      child: Text(
                        'Đang tải dữ liệu ' +
                            curNum.value.toString() +
                            '/' +
                            numRes.value.toString(),
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: CommonConsts.prkColor, fontSize: 18),
                      ),
                    ),
                  ),
                ),
              ),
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
                        return Obx(() => SingleChildScrollView(
                              child: Column(
                                children: [
                                  for (int i = 0; i < listPath.length; i++)
                                    _buildSameResult(listPath[i].toString())
                                ],
                              ),
                            ));
                      }
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildSameResult(String filePath) {
    if (filePath != '') {
      return Container(
        height: Get.height,
        child: SfPdfViewer.file(File(filePath)),
      );
    } else {
      return Center(
          child: Text(
        "Chưa có kết quả",
        style: CommonConsts.TextStyle_Font01,
      ));
    }
  }
}
