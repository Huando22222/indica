import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultService_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:get/get.dart';
import 'package:grouped_list/grouped_list.dart';

class traCuuKQ_View extends StatelessWidget {
  traCuuKQ_View({Key? key}) : super(key: key);
  final utils = CommonFunts();
  //var listDichVu = [].obs;

  Future<List<dynamic>> LoadData() async {
    CommonConsts.showWaitData('Tai du lieu');
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    khamBenhController kbCltr = Get.find();
    var res = await kbCltr.Get_ListREG002ByPtnId(ptnId: Get.arguments['ptnid']);
    if (res.Succeeded) {
      CommonConsts.showdismiss();
      return CommonFunts.TolowerAllkeys(res.Data);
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
            'Tra cứu',
            style: CommonConsts.TextStyle_Font01,
          ),
          centerTitle: true,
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
                      groupBy: (element) => element['exdate'],
                      groupComparator: (value1, value2) =>
                          value2.compareTo(value1),
                      order: GroupedListOrder.ASC, // optional
                      groupSeparatorBuilder: (String groupByValue) => Container(
                          child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: CommonConsts.decorAppbar,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'Ngày: ' +
                                      CommonFunts.toDateTime(groupByValue),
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
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    element['sernamevn'],
                                    style:
                                        CommonConsts.TextStyle_titileListView,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          trailing: IconButton(
                            onPressed: () {
                              if (element['sernamevn'] != 'Xét nghiệm') {
                                Get.to(() => resultService_View(),
                                    arguments: element["regserid"]);
                              }
                            },
                            icon: Icon(
                              Icons.view_timeline_outlined,
                              size: 30,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ),
                      // itemComparator: (item1, item2) => item1['ser_grpname']
                      //     .compareTo(item2['ser_grpname']), // optional
                      //useStickyGroupSeparators: true, // optional
                      floatingHeader: false, // optional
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
