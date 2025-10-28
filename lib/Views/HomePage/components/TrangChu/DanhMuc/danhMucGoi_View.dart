import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/PhongKham/chiTietGoiDichVu_View.dart';
// ignore: unused_import
import 'package:fomes_mobile/Views/HomePage/components/mainController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:get/get.dart';
import 'package:fomes_mobile/Consts/Fonts.dart';
import 'package:intl/intl.dart';

class danhMucGoi_View extends StatelessWidget {
  danhMucGoi_View({Key? key}) : super(key: key);

  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();

  final TextEditingController txtSemName = TextEditingController();
  final listSemService = [].obs;
  final selectIndex = 0.obs;
  Get_Sem001ByName() async {
    selectIndex.value = 0;
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    PhongKhamController pkcltr = Get.find();
    var res = await pkcltr.Get_ListSem001ByName(txtSemName.text);
    if (res.Succeeded) {
      listSemService.value = CommonFunts.TolowerAllkeys(res.Data as List);
    }

    CommonConsts.showdismiss();
  }

  Color selectColor(int index) {
    if (selectIndex.value == index) {
      return Colors.green;
    } else
      return CommonConsts.prkColor;
  }

  @override
  Widget build(BuildContext context) {
    Get_Sem001ByName();
    if (Get.isRegistered<PhongKhamController>()) Get.put(PhongKhamController());
    return SafeArea(
        child: GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Gói dịch vụ'),
        body: SingleChildScrollView(
          child: Column(
            children: [_buildFindBA(context)],
          ),
        ),
      ),
    ));
  }

  Widget _buildFindBA(BuildContext context) {
    // mainController mainCtrler = Get.find();
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              _buildTextTenKhachHang(),
              Container(
                height: Get.height * 0.8,
                child: Obx(() => ListView.builder(
                    itemCount: listSemService.length,
                    itemBuilder: (context, index) {
                      var semTotal = NumberFormat.decimalPattern()
                          .format(listSemService[index]["semtotal"]);
                      return Obx(() => Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Container(
                              decoration: CommonConsts.decorItemList(),
                              child: ListTile(
                                  onTap: () {
                                    selectIndex.value = index;
                                  },
                                  // leading: Obx(() => Checkbox(
                                  //       onChanged: (value) {
                                  //         selectIndex.value = index;
                                  //         if (value!) {
                                  //           var listExist = mainCtrler
                                  //               .listMainChoosePackage
                                  //               .where((it) =>
                                  //                   it['sempackid'] ==
                                  //                   listSemService[selectIndex
                                  //                       .value]['sempackid']);
                                  //           if (listExist.length == 0) {
                                  //             mainCtrler.listMainChoosePackage
                                  //                 .add({
                                  //               'sempackid': listSemService[
                                  //                       selectIndex.value]
                                  //                   ['sempackid'],
                                  //               'sempacknamevn': listSemService[
                                  //                       selectIndex.value]
                                  //                   ['sempacknamevn']
                                  //             });
                                  //           }
                                  //         } else {
                                  //           var firstIt = mainCtrler
                                  //               .listMainChoosePackage
                                  //               .firstWhere((it) =>
                                  //                   it['sempackid'] ==
                                  //                   listSemService[selectIndex
                                  //                       .value]['sempackid']);
                                  //           mainCtrler.listMainChoosePackage
                                  //               .remove(firstIt);
                                  //         }
                                  //       },
                                  //       value: mainCtrler.listMainChoosePackage
                                  //               .where((p0) =>
                                  //                   p0['sempackid'] ==
                                  //                   listSemService[index]
                                  //                       ['sempackid'])
                                  //               .length >
                                  //           0,
                                  //     )),
                                  title: textTemplate(
                                      title: listSemService[index]
                                          ['sempacknamevn'],
                                      style: CommonConsts.TextStyle_Font01
                                          .copyWith(color: selectColor(index))),
                                  subtitle: Text('Đơn giá: $semTotal',
                                      style:
                                          CommonConsts.TextStyle_Font01_Regular
                                              .copyWith(
                                                  fontSize: 15,
                                                  color: selectColor(index))),
                                  trailing: wg_trailingDetail(
                                      witdth: 90,
                                      onTap: () {
                                        selectIndex.value = index;
                                        Get.to(() => chiTietGoiDichVu_View(),
                                            arguments: listSemService[index]);
                                      },
                                      color: selectColor(index))),
                            ),
                          ));
                    })),
              )
            ],
          ),
        ),
      ],
    );
  }

  _buildTextTenKhachHang() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: Get.width - 30,
        child: Row(
          children: [
            Text(
              'Tìm gói dịch vụ',
              style: TextStyle(
                  fontSize: 17,
                  color: CommonConsts.prkColor,
                  fontFamily: Fonts.SourceSerifPro),
            ),
            SizedBox(
              width: 8,
            ),
            Expanded(
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(color: Colors.black38, blurRadius: 1)
                    ]),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextFormField(
                    controller: txtSemName,
                    style: TextStyle(color: CommonConsts.prkColor),
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      enabledBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      suffix: IconButton(
                        onPressed: () {
                          Get_Sem001ByName();
                        },
                        icon: Icon(
                          Icons.search,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
