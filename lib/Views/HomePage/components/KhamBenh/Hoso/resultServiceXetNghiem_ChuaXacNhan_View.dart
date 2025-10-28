import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultSameServiceXetNghiem_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:get/get.dart';
import 'package:grouped_list/grouped_list.dart';

import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class resultServiceXetNghiem_ChuaXacNhan_View extends StatelessWidget {
  resultServiceXetNghiem_ChuaXacNhan_View({Key? key}) : super(key: key);
  //TabController tabCtrler = TabController(length: length, vsync: vsync)
  final utils = CommonFunts();
  final pdfFlePath = ''.obs;
  final listServiceXetNghiem = [].obs;
  getListResutlXetNghiem() async {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    if (listServiceXetNghiem.length == 0) {
      if (Get.arguments != null) {
        String regid = Get.arguments['regid'];
        var res = await ptCtrl.Get_ListServiceResultXNByRegid(
            regId: regid, viewres: true);
        if (res.Succeeded) {
          listServiceXetNghiem.value = CommonFunts.TolowerAllkeys(res.Data);
        }
      }
    }
  }

  downloadAndSavePdf() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    if (Get.arguments != null) {
      final directory = await getApplicationDocumentsDirectory();
      String regid = Get.arguments['regid'];
      final file = File('${directory.path}/rpXN_$regid.pdf');
      if (await file.exists()) {
        //return file.path;
        file.delete();
      }
      if (!Get.isRegistered<khamBenhController>())
        Get.put(khamBenhController());

      var res = await ptCtrl.Get_ResultXNByRegid(regId: regid, viewres: true);
      if (res.Data != null) {
        await file.writeAsBytes(base64Decode(res.Data));
        pdfFlePath.value = file.path;
        getListResutlXetNghiem();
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
      child: DefaultTabController(
        length: 2,
        initialIndex: 0,
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                keyLang.a_100_KetQua.tr,
                style: CommonConsts.TextStyle_Font01.copyWith(
                    color: Colors.white, fontSize: 22),
              ),
              centerTitle: true,
              bottom: TabBar(tabs: [
                Tab(
                  child: Text(
                    'Tổng hợp',
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: Colors.white, fontSize: 18),
                  ),
                ),
                Tab(
                  child: Text(
                    'Chi tiết',
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: Colors.white, fontSize: 18),
                  ),
                ),
              ]),
            ),
            body: TabBarView(
              children: [
                buildRpKetquaXn(),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Container(
                      height: Get.height,
                      child: GroupedListView<dynamic, String>(
                        elements: listServiceXetNghiem,
                        groupBy: (element) => element['sernamevn'],
                        groupSeparatorBuilder: (String groupByValue) =>
                            Container(
                                child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: CommonConsts.decorAppbar,
                                child: Row(
                                  children: [
                                    Container(
                                      width: 200,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          groupByValue,
                                          style: CommonConsts
                                                  .TextStyle_titileListView
                                              .copyWith(
                                                  color: Color.fromARGB(
                                                      255, 187, 60, 13)),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 25.0),
                                              child: Text(
                                                'Kết quả',
                                                style: CommonConsts
                                                        .TextStyle_titileListView
                                                    .copyWith(
                                                        color: Color.fromARGB(
                                                            255, 187, 60, 13)),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )),
                        itemBuilder: (context, dynamic element) => Container(
                            decoration: CommonConsts.decorItemList(),
                            child: ListTile(
                              title: Row(
                                children: [
                                  Container(
                                    width: 200,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text(
                                        element['servicecode'],
                                        style: CommonConsts
                                                .TextStyle_titileListView
                                            .copyWith(
                                                fontSize: 14,
                                                color: CommonConsts.prkColor),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Center(
                                        child: Text(
                                          element['servicevalue'] == null
                                              ? ''
                                              : element['servicevalue'],
                                          style: CommonConsts
                                                  .TextStyle_titileListView
                                              .copyWith(
                                                  fontSize: 14,
                                                  color: CommonConsts.prkColor),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'Trị số tham chiếu: ' + element['servicemid'],
                                  style: CommonConsts.TextStyle_titileListView
                                      .copyWith(
                                          fontSize: 12, color: Colors.blue),
                                ),
                              ),
                              trailing: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                    side: BorderSide.none),
                                onPressed: () {
                                  Get.to(
                                      () => resultSameServiceXetNghiem_View(),
                                      arguments: element);
                                },
                                child: Icon(Icons.view_array_outlined),
                              ),
                            )),
                        itemComparator: (item1, item2) => item1['serid']
                            .compareTo(item2['serid']), // optional
                        useStickyGroupSeparators: true, // optional
                        floatingHeader: false, // optional
                        order: GroupedListOrder.ASC, // optional
                      )),
                )
              ],
            )),
      ),
    );
  }

  buildRpKetquaXn() {
    return FutureBuilder(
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
    );
  }
}
