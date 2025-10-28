import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class find_GrpService {
  var Ultils = CommonFunts();

  var listGrpService = <dynamic>[].obs;

  var listService = <dynamic>[].obs;
  var listChooseService = <dynamic>[].obs;
  var selectIndexService = 0.obs;
  var selectIndexGrp = 0.obs;

  late bool isloaddGrp = false;
  late bool isloaddService = false;

  Future<dynamic> getListGrpService() async {
    PhongKhamController pkCltr = Get.find();
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await pkCltr.Get_ListGrp_Service();
    if (res.Succeeded) {
      listGrpService.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
    isloaddGrp = true;

    CommonConsts.showdismiss();
  }

  Future<dynamic> getLisService(grpId) async {
    PhongKhamController pkCltr = Get.find();
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await pkCltr.Get_ListService(grpId);
    if (res.Succeeded) {
      var list = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();

      for (var item in list) {
        if (listChooseService.length > 0) {
          var findit = listChooseService
              .where((element) => element['serid'] == item['serid']);
          if (findit.length > 0)
            item['choose'] = true.obs;
          else
            item['choose'] = false.obs;
        } else
          item['choose'] = false.obs;
      }
      listService.value = list;
    }
    isloaddService = true;
    CommonConsts.showdismiss();
  }

  var tabIndexService = 0.obs;
  Widget findGrpService({required BuildContext context}) {
    if (!isloaddGrp) getListGrpService();
    return ListView.builder(
        itemCount: listGrpService.length,
        itemBuilder: (context, index) {
          String grpName = listGrpService[index]["ser_grpname"].toString();
          return Obx(() => Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                  decoration: CommonConsts.decorItemList(),
                  child: ListTile(
                      onTap: () {
                        selectIndexGrp.value = index;
                      },
                      selected: selectIndexGrp.value == index,
                      selectedColor: Colors.green,
                      title: Text(
                        grpName,
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            fontSize: 18),
                      ),
                      trailing: wg_trailingDetail(
                        detailText: 'Chi tiết',
                        onTap: () {
                          selectIndexGrp.value = index;
                          tabIndexService.value = 1;
                          listService.value = [];
                          getLisService(listGrpService[selectIndexGrp.value]
                              ['ser_grpid']);
                        },
                      )),
                ),
              ));
        });
  }

  Widget findService(
      {required BuildContext context, required Function() backGrp}) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 30,
              child: IconButton(
                  onPressed: backGrp,
                  icon: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: CommonConsts.prkColor,
                    size: 30,
                  )),
            ),
            Expanded(
              child: Center(
                child: Text(
                  'Nhóm: ' +
                      listGrpService[selectIndexGrp.value]['ser_grpname']
                          .toString(),
                  style: CommonConsts.TextStyle_Font01.copyWith(
                      color: CommonConsts.prkColor, fontSize: 18),
                ),
              ),
            )
          ],
        ),
        Expanded(
          child: ListView.builder(
              itemCount: listService.length,
              itemBuilder: (context, index) {
                String serName = listService[index]["sernamevn"];
                // var donGia = NumberFormat.decimalPattern()
                //     .format(listService[index]["sertotal"]);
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
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    fontSize: 18),
                          ),
                          subtitle: Text(
                              'Đơn giá: ' +
                                  NumberFormat.decimalPattern()
                                      .format(listService[index]['sertotal']),
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(fontSize: 15)),
                          leading: Obx(() => Checkbox(
                                onChanged: (value) {
                                  selectIndexService.value = index;
                                  if (value!) {
                                    (listService[index]['choose']! as RxBool)
                                        .value = true;
                                    listChooseService.add({
                                      'serid': listService[index]['serid'],
                                      'sernamevn': listService[index]
                                          ['sernamevn'],
                                      'ser_grpid': listService[index]
                                          ['ser_grpid']
                                    });
                                  } else {
                                    (listService[index]['choose']! as RxBool)
                                        .value = false;
                                    if (listChooseService.length > 0) {
                                      var firstIt =
                                          listChooseService.firstWhere((it) =>
                                              it['serid'] ==
                                              listService[index]['serid']);
                                      listChooseService.remove(firstIt);
                                    }
                                  }
                                },
                                value: (listService[index]['choose']! as RxBool)
                                    .value,
                              )),
                          trailing: wg_trailingDetail(detailText: 'Mô tả'),
                        ),
                      ),
                    ));
              }),
        ),
      ],
    );
  }
}
