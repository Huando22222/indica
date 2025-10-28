import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:get/get.dart';
import 'package:grouped_list/grouped_list.dart';

class resultSameServiceXetNghiem_View extends StatelessWidget {
  resultSameServiceXetNghiem_View({Key? key}) : super(key: key);
  //TabController tabCtrler = TabController(length: length, vsync: vsync)
  final utils = CommonFunts();

  final listServiceXetNghiem = [].obs;
  getListResutlXetNghiem() async {
    SignIn_Controller sign = Get.find();
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    if (listServiceXetNghiem.length == 0) {
      if (Get.arguments != null) {
        String servicecode = Get.arguments['servicecode'];
        var res = sign.roles.contains(Roles.Guest)
            ? await ptCtrl.Get_SameServiceResultXNByRegid(
                servicecode: servicecode)
            : await ptCtrl.Get_SameServiceResultXNByPTNID(
                ptnid: Get.arguments['ptnid'], servicecode: servicecode);
        if (res.Succeeded) {
          listServiceXetNghiem.value = CommonFunts.TolowerAllkeys(res.Data);
        }
      }
    }
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                keyLang.a_100_KetQua.tr + " tương tự",
                style: CommonConsts.TextStyle_Font01.copyWith(
                    color: Colors.white, fontSize: 22),
              ),
              centerTitle: true,
            ),
            body: FutureBuilder(
                future: getListResutlXetNghiem(),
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
                    return Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: GroupedListView<dynamic, String>(
                        elements: listServiceXetNghiem,
                        groupBy: (element) =>
                            'Ngày khám: ' +
                            CommonFunts.toDateTime(element['regdate'],
                                formatDate: 'dd/MM/yyy'),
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
                                            MainAxisAlignment.center,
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
                                      padding: const EdgeInsets.only(left: 15),
                                      child: Center(
                                        child: Text(
                                          element['servicevalue'],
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
                              // trailing: OutlinedButton(
                              //   style: OutlinedButton.styleFrom(
                              //       side: BorderSide.none),
                              //   onPressed: () {
                              //     Get.to(
                              //         () => resultSameServiceXetNghiem_View(),
                              //         arguments: element);
                              //   },
                              //   child: Icon(Icons.view_array_outlined),
                              // ),
                            )),
                        itemComparator: (item1, item2) => item1['serid']
                            .compareTo(item2['serid']), // optional
                        useStickyGroupSeparators: true, // optional
                        floatingHeader: false, // optional
                        order: GroupedListOrder.ASC, // optional
                      ),
                    );
                  }
                })));
  }
}
