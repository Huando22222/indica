import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:get/get.dart';
import 'package:grouped_list/grouped_list.dart';

class chiTietPhatDo_View extends StatelessWidget {
  chiTietPhatDo_View({Key? key}) : super(key: key);
  final utils = CommonFunts();
  //var listDichVu = [].obs;

  Future<List<dynamic>> LoadData() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    khamBenhController kbCltr = Get.find();
    var res = await kbCltr.Get_ChiTietLichDieuTri(ctrId: Get.arguments);
    if (res.Succeeded) {
      CommonConsts.showdismiss();
      return (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
    CommonConsts.showdismiss();
    return [];
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            keyLang.a_101_LieuTrinhDieuTri.tr,
            style: CommonConsts.TextStyle_Font01,
          ),
          flexibleSpace: Container(
            decoration: CommonConsts.decorAppbar,
          ),
        ),
        body: Container(
          padding: EdgeInsets.only(top: 10),
          child: FutureBuilder(
              future: LoadData(),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Text('');
                } else if (snapshot.hasData) {
                  if (snapshot.data != null) {
                    return GroupedListView<dynamic, String>(
                      elements: snapshot.data,
                      groupBy: (element) =>
                          CommonFunts.toDateTime(element['exdate']),
                      groupSeparatorBuilder: (String groupByValue) => Container(
                          child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: CommonConsts.decorAppbar,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  groupByValue,
                                  style: CommonConsts.TextStyle_titileListView
                                      .copyWith(
                                          color:
                                              Color.fromARGB(255, 238, 76, 17)),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                      itemBuilder: (context, dynamic element) => Container(
                          decoration: CommonConsts.decorItemList(),
                          child: ListTile(
                            title: Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(
                                element['sernamevn'],
                                style: CommonConsts.TextStyle_titileListView,
                              ),
                            ),
                          )),
                      itemComparator: (item1, item2) =>
                          item1['serid'].compareTo(item2['serid']), // optional
                      useStickyGroupSeparators: true, // optional
                      floatingHeader: false, // optional
                      order: GroupedListOrder.ASC, // optional
                    );
                  } else {
                    return Text('No data');
                  }
                } else {
                  return Text('No data');
                }
              }),
        ),
      ),
    );
  }
}
