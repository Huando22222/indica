import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:get/get.dart';
import 'package:grouped_list/grouped_list.dart';

class danhSachDangKy_View extends StatelessWidget {
  danhSachDangKy_View({Key? key}) : super(key: key);
  final utils = CommonFunts();
  final listDichVu = [].obs;

  LoadData() async {
    CommonConsts.showWaitData('Tai du lieu');
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    khamBenhController kbCltr = Get.find();
    var res = await kbCltr.Get_ListREG002(regId: '');
    if (res.Succeeded) {
      listDichVu.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    LoadData();
    return SafeArea(
      child: Scaffold(
        body: GroupedListView<dynamic, String>(
          elements: listDichVu,
          groupBy: (element) => element['ser_grpname'],
          groupSeparatorBuilder: (String groupByValue) => Obx(
            () => Container(
                child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    groupByValue,
                    style: CommonConsts.textStyle_01,
                  ),
                ),
              ],
            )),
          ),
          itemBuilder: (context, dynamic element) => Container(
              decoration: CommonConsts.decorItemList(),
              child: ListTile(
                title: Text(element['sernamevn']),
                trailing:
                    IconButton(onPressed: () {}, icon: Icon(Icons.details)),
              )),
          itemComparator: (item1, item2) =>
              item1['regserid'].compareTo(item2['regserid']), // optional
          useStickyGroupSeparators: true, // optional
          floatingHeader: true, // optional
          order: GroupedListOrder.ASC, // optional
        ),
      ),
    );
  }
}
