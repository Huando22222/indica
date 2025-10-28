import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/ThongTinBacSi/editSummaryDoctor_View.dart';

import 'package:get/get.dart';
import 'package:zefyrka/zefyrka.dart';

class thongTinBacSi_View extends StatelessWidget {
  thongTinBacSi_View({Key? key}) : super(key: key);
  final CommonFunts Utils = CommonFunts();
  final SignIn_Controller sign = Get.find();
  final zefyctrler = ZefyrController().obs;
  dynamic getInfoDoctor() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (Get.isRegistered<PhongKhamController>()) {
      PhongKhamController pkCtrl = Get.find();
      var userName = null;
      if (Get.arguments != null) userName = Get.arguments['username'];
      var res = await pkCtrl.Get_InfoDoctor(username: userName);
      var summary = res.Data["summary"];
      if (summary != null) {
        NotusDocument doc = NotusDocument();
        doc.insert(0, summary);
        zefyctrler.value = ZefyrController(doc);
      }
      CommonConsts.showdismiss();
      return res.Data;
    } else {
      PhongKhamController pkCtrl = Get.put(PhongKhamController());
      var userName = null;
      if (Get.arguments != null) userName = Get.arguments['username'];
      var res = await pkCtrl.Get_InfoDoctor(username: userName);

      CommonConsts.showdismiss();
      return res.Data;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(keyLang.a_91_Thong_Tin_bac_Si.tr,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.white, fontSize: 22)),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: CommonConsts.decorAppbar,
          ),
        ),
        body: FutureBuilder(
          future: getInfoDoctor(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Text('');
            } else if (snapshot.hasError) {
              return Text('Err');
            } else {
              if (snapshot.data != '') {
                var summary = snapshot.data["summary"];
                if (summary != null) {
                  NotusDocument doc = NotusDocument();
                  doc.insert(0, summary);
                  zefyctrler.value = ZefyrController(doc);
                }
              }
              return Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.only(top: 20),
                      height: Get.height * 0.2,
                      child: ClipOval(
                        child: Image.memory(
                          base64Decode(snapshot.data["emppic"].toString()),
                        ),
                      ),
                    ),
                    Expanded(
                        child: Padding(
                      padding: const EdgeInsets.only(top: 20, left: 50),
                      child: Center(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                    width: 150,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          snapshot.data["emptitle"].toString() +
                                              ": ",
                                          style: CommonConsts.TextStyle_Font01
                                              .copyWith(
                                                  color: Colors.green,
                                                  fontSize: 18),
                                        ),
                                      ],
                                    )),
                                Expanded(
                                    child: Text(
                                        snapshot.data["empname"].toString(),
                                        style: CommonConsts.TextStyle_Font01
                                            .copyWith(
                                                color: Colors.blue,
                                                fontSize: 18))),
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                    width: 150,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(keyLang.a_92_Chuyenkhoa.tr + ' :',
                                            style: CommonConsts.TextStyle_Font01
                                                .copyWith(
                                                    color: Colors.green,
                                                    fontSize: 18)),
                                      ],
                                    )),
                                Expanded(
                                    child: Text(
                                        snapshot.data["empqual"].toString(),
                                        style: CommonConsts.TextStyle_Font01
                                            .copyWith(
                                                color: Colors.blue,
                                                fontSize: 18))),
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                    width: 150,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                            keyLang.a_93_ChungChiHanhNghe.tr +
                                                ' :',
                                            style: CommonConsts.TextStyle_Font01
                                                .copyWith(
                                                    color: Colors.green,
                                                    fontSize: 18)),
                                      ],
                                    )),
                                Expanded(
                                    child: Text(
                                        snapshot.data["certificate"].toString(),
                                        style: CommonConsts.TextStyle_Font01
                                            .copyWith(
                                                color: Colors.blue,
                                                fontSize: 18))),
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Container(
                                        width: 200,
                                        child: Text(
                                            keyLang.a_94_LyLichTrichNgang.tr,
                                            style: CommonConsts.TextStyle_Font01
                                                .copyWith(
                                                    color: Colors.green,
                                                    fontSize: 18)),
                                      ),
                                    ],
                                  ),
                                ),
                                Visibility(
                                  visible: sign.roles.contains(Roles.Guest)
                                      ? false
                                      : true,
                                  child: SizedBox(
                                      width: 100,
                                      child: IconButton(
                                        onPressed: () async {
                                          await Get.to(editSummaryDoctor_View(),
                                              arguments: snapshot.data);
                                          getInfoDoctor();
                                        },
                                        icon: Icon(
                                          Icons.edit_note,
                                          color: Colors.blue,
                                          size: 30,
                                        ),
                                      )),
                                )
                              ],
                            ),
                            Expanded(
                                child: Obx(() => ZefyrEditor(
                                      controller: zefyctrler.value,
                                      readOnly: true,
                                    )))
                          ],
                        ),
                      ),
                    ))
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
