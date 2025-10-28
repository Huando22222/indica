import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultServiceSameResult_View.dart';
//import 'package:flutter_html/flutter_html.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:get/get.dart';
//import 'package:flutter_html/flutter_html.dart';
//import 'package:webview_flutter/webview_flutter.dart';

import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class resultService_View extends StatelessWidget {
  resultService_View({Key? key}) : super(key: key);
  //var htmlRes = ''.obs;
  // late WebViewController _controller;
  // getResult(WebViewController controler) async {
  //   if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
  //   khamBenhController kbCtrl = Get.find();
  //   var res = await kbCtrl.Get_REP001(regserId: '');
  //   // if (res.Succeeded) htmlRes.value = res.Data;
  //   // _controller.loadUrl(Uri.dataFromString(htmlRes.value,
  //   //         mimeType: 'text/html', encoding: Encoding.getByName('utf-8'))
  //   //     .toString());
  // }
  final utils = CommonFunts();
  final pdfFlePath = ''.obs;
  downloadAndSavePdf() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (Get.arguments != null) {
      String regserid = Get.arguments['regserid'];
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/ketqua_$regserid.pdf');
      if (await file.exists()) {
        //return file.path;
        file.delete();
      }
      print('path:' + file.path);
      if (!Get.isRegistered<khamBenhController>())
        Get.put(khamBenhController());
      khamBenhController kbCtrl = Get.find();
      var res = await kbCtrl.Get_REP001(regserId: regserid);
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
              OutlinedButton(
                  style: OutlinedButton.styleFrom(side: BorderSide.none),
                  onPressed: () {
                    print(Get.arguments);
                    Get.to(() => resultServiceSameResult_View(),
                        arguments: Get.arguments);
                  },
                  child: Icon(
                    Icons.view_array_outlined,
                    color: Colors.white,
                  ))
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
          )
          // PdfView(path: pdfFlePath!),
          //  WebView(
          //   initialUrl: '',
          //   onWebViewCreated: (WebViewController webViewController) async {
          //     _controller = webViewController;
          //     await getResult(_controller);
          //   },
          // )
          // body: Obx(() => SingleChildScrollView(
          //       child: Center(
          //         child: Html(data: htmlRes.value),
          //       ),
          //     )),
          ),
    );
  }
}
