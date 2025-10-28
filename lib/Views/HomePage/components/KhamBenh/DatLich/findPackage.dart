import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class find_Package {
  var Ultils = CommonFunts();

  var listPackage = <dynamic>[].obs;

  var listService = <dynamic>[].obs;
  var selectIndexService = 0.obs;
  var selectIndexPackage = 0.obs;
  var listChooPackage = <dynamic>[].obs;

  late bool isloadPackage = false;
  late bool isloaddService = false;

  Future<dynamic> getListPackage() async {
    PhongKhamController pkCltr = Get.find();
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await pkCltr.Get_ListSem001();
    if (res.Succeeded) {
      var list = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();

      for (var item in list) {
        if (listChooPackage.length > 0) {
          var findit = listChooPackage
              .where((element) => element['sempackid'] == item['sempackid']);
          if (findit.length > 0)
            item['choose'] = true.obs;
          else
            item['choose'] = false.obs;
        } else
          item['choose'] = false.obs;
      }
      listPackage.value = list;
    }
    isloadPackage = true;

    CommonConsts.showdismiss();
  }

  Future<dynamic> getLisService(sempackageId) async {
    PhongKhamController pkCltr = Get.find();
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await pkCltr.Get_ListSem002(sempackageId);
    if (res.Succeeded) {
      listService.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
    isloaddService = true;
    CommonConsts.showdismiss();
  }

  var tabIndexGrp = 0.obs;
  Widget findPackage({required BuildContext context}) {
    if (!isloadPackage) getListPackage();
    return ListView.builder(
        itemCount: listPackage.length,
        itemBuilder: (context, index) {
          String grpName = listPackage[index]["sempacknamevn"].toString();
          return Obx(() => Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                  decoration: CommonConsts.decorItemList(),
                  child: ListTile(
                      onTap: () {
                        selectIndexPackage.value = index;
                      },
                      selected: selectIndexPackage.value == index,
                      selectedColor: Colors.green,
                      title: Text(
                        grpName,
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            fontSize: 18),
                      ),
                      leading: Obx(() => Checkbox(
                            onChanged: (value) {
                              selectIndexService.value = index;
                              if (value!) {
                                (listPackage[index]['choose']! as RxBool)
                                    .value = true;
                                listChooPackage.add({
                                  'sempackid': listPackage[index]['sempackid'],
                                  'sempacknamevn': listPackage[index]
                                      ['sempacknamevn']
                                });
                              } else {
                                (listPackage[index]['choose']! as RxBool)
                                    .value = false;
                                if (listChooPackage.length > 0) {
                                  var firstIt = listChooPackage.firstWhere(
                                      (it) =>
                                          it['sempackid'] ==
                                          listPackage[index]['sempackid']);
                                  listChooPackage.remove(firstIt);
                                }
                              }
                            },
                            value:
                                (listPackage[index]['choose']! as RxBool).value,
                          )),
                      trailing: wg_trailingDetail(
                        detailText: 'Chi tiết',
                        onTap: () {
                          tabIndexGrp.value = 1;
                          selectIndexPackage.value = index;
                        },
                      )),
                ),
              ));
        });
  }

  Widget findService(BuildContext context, String sempackageId,
      List lstChooseService, Function()? onPressed) {
    if (!isloaddService) getLisService(sempackageId);
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 30,
              child: IconButton(
                  onPressed: onPressed,
                  icon: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: CommonConsts.prkColor,
                    size: 30,
                  )),
            ),
            Expanded(
              child: Center(
                child: Text(
                  'Gói: ' +
                      listPackage[selectIndexPackage.value]['sempacknamevn']
                          .toString(),
                  style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                      color: CommonConsts.prkColor, fontSize: 18),
                ),
              ),
            ),
            SizedBox(
              width: 50,
              child: IconButton(
                icon: Icon(
                  Icons.add_circle_outline_sharp,
                  color: Colors.blue,
                ),
                onPressed: () {},
              ),
            )
          ],
        ),
        Expanded(
          child: ListView.builder(
              itemCount: listService.length,
              itemBuilder: (context, index) {
                String serName = listService[index]["sernamevn"];
                var donGia = NumberFormat.decimalPattern()
                    .format(listService[index]["semtotal"]);
                return Obx(() => Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Container(
                        decoration: CommonConsts.decorItemList(),
                        child: ListTile(
                            onTap: () {
                              selectIndexService.value = index;
                            },
                            selected: selectIndexService.value == index,
                            selectedColor: Colors.green,
                            title: Text(
                              serName,
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(fontSize: 18),
                            ),
                            subtitle: Text('Đơn giá: $donGia',
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(fontSize: 15)),
                            trailing: wg_trailingDetail(detailText: 'Mô tả')),
                      ),
                    ));
              }),
        ),
      ],
    );
  }
}
