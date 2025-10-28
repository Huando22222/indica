import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:get/get.dart';

class lichLamViecPK_View extends StatelessWidget {
  lichLamViecPK_View({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isSing = Get.isRegistered<Calendar_Gbl>(tag: 'lichbacsi');
    if (!isSing)
      Get.lazyPut<Calendar_Gbl>(() => Calendar_Gbl(), tag: 'lichbacsi');
    var pkCltr = Get.put(PhongKhamController());
    var listSche = <List<dynamic>>[].obs;
    var listDayOff = <dynamic>[].obs;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          keyLang.a_50_Lich_Lam_Viec.tr,
          style: CommonConsts.TextStyle_Font01.copyWith(
              color: Colors.white, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          _buildText_NgayLamViec(pkCltr, listSche),
          Container(
            height: Get.height * 0.5,
            child: FutureBuilder(
              future: pkCltr.Get_ListScheClinic(pkCltr),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  // return Center(
                  //     child: const CircularProgressIndicator.adaptive());
                  return Text('');
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Error'),
                  );
                } else {
                  listSche.value = (snapshot.data as List<List<dynamic>>);
                  return Obx(() => ListView.builder(
                      itemCount: listSche.length,
                      itemBuilder: (BuildContext context, int index) {
                        List<String> day = pkCltr.toDaySche(listSche[index]);
                        return _buildNgayLamViec(listSche, day, index, pkCltr);
                      }));
                }
              },
            ),
          ),
          _buildText_NgayNghi(context, pkCltr, listDayOff),
          Expanded(
            child: FutureBuilder(
              future: pkCltr.Get_lstDayOffClinic(""),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  // return Center(
                  //     child: const CircularProgressIndicator.adaptive());
                  return Text('');
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Error'),
                  );
                } else {
                  listDayOff.value = (snapshot.data as List<dynamic>);
                  return Obx(() => ListView.builder(
                      itemCount: listDayOff.length,
                      itemBuilder: (BuildContext context, int index) {
                        print(listDayOff[index]["dayoff"]);
                        String day =
                            pkCltr.toDateTime(listDayOff[index]["dayoff"]);
                        return _buildNgayNghi(listDayOff, day, index, pkCltr);
                      }));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Container _buildText_NgayNghi(
      BuildContext context, PhongKhamController pkCtrl, RxList lstDayOff) {
    // SignIn_Controller sign = Get.find();
    return Container(
      decoration: CommonConsts.decorItemList(),
      child: Row(
        children: [
          Container(
            width: Get.width * 0.8,
            padding: EdgeInsets.all(8.0),
            child: Text(
              keyLang.a_74_Ngay_nghi.tr,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.green, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  Container _buildText_NgayLamViec(PhongKhamController pkCtrl, RxList lstData) {
    //SignIn_Controller sign = Get.find();
    return Container(
      decoration: CommonConsts.decorItemList(),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.0),
            child: Text(
              keyLang.a_73_Ngay_lam_viec.tr,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.green, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  Column _buildNgayLamViec(RxList<dynamic> lstData, List<String> text,
      int index, PhongKhamController pkCtrl) {
    //SignIn_Controller sign = Get.find();
    return Column(
      children: [
        Container(
          height: 60,
          width: Get.width * 70,
          decoration: CommonConsts.decorItemList(),
          //color: index % 2 == 0 ? Colors.yellow.shade100 : Colors.green.shade100,
          child: ListTile(
            title: Row(
              children: [
                Container(
                  padding: EdgeInsets.only(right: 5),
                  width: 90,
                  child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(text[0],
                            style: CommonConsts.TextStyle_Font01.copyWith(
                                color: Colors.green)),
                      ]),
                ),
                Text(text[1],
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: Colors.blue)),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 3,
        )
      ],
    );
  }

  Container _buildNgayNghi(
      RxList lstDayOff, String text, int index, PhongKhamController pkCtrl) {
    //SignIn_Controller sign = Get.find();
    return Container(
      height: 50,
      width: Get.width * 70,
      decoration: CommonConsts.decorItemList(),
      //color: index % 2 == 0 ? Colors.yellow.shade100 : Colors.green.shade100,
      child: ListTile(
        title: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 80),
                    child: Text(text,
                        style: CommonConsts.TextStyle_Font01.copyWith(
                            color: Colors.blue)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
