// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/mainController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:get/get.dart';
import 'package:fomes_mobile/Consts/Fonts.dart';

class danhMucDichVu_View extends StatelessWidget {
  danhMucDichVu_View({Key? key}) : super(key: key);

  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();

  final TextEditingController txtServiceName = TextEditingController();
  final listService = [].obs;
  final indexselect = 0.obs;
  Get_ServiceByName() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    PhongKhamController pkcltr = Get.find();
    var res = await pkcltr.Get_ListServiceByName(txtServiceName.text);
    if (res.Succeeded) {
      listService.value = CommonFunts.TolowerAllkeys(res.Data as List);
    }

    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    Get_ServiceByName();
    if (Get.isRegistered<PhongKhamController>()) Get.put(PhongKhamController());
    return SafeArea(
        child: GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Chi tiết dịch vụ'),
        body: SingleChildScrollView(
          child: Column(
            children: [_buildFindBA(context)],
          ),
        ),
      ),
    ));
  }

  Color selectColor(int index) {
    if (indexselect.value == index) {
      return Colors.green;
    } else
      return CommonConsts.prkColor;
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
                    itemCount: listService.length,
                    itemBuilder: (context, index) {
                      return Obx(() => Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Container(
                              decoration: CommonConsts.decorItemList(),
                              child: ListTile(
                                onTap: () {
                                  indexselect.value = index;
                                },
                                // leading: Obx(() => Checkbox(
                                //       onChanged: (value) {
                                //         indexselect.value = index;
                                //         if (value!) {
                                //           var listExist = mainCtrler
                                //               .listMainChooseService
                                //               .where((it) =>
                                //                   it['serid'] ==
                                //                   listService[indexselect.value]
                                //                       ['serid']);
                                //           if (listExist.length == 0) {
                                //             mainCtrler.listMainChooseService.add({
                                //               'serid':
                                //                   listService[indexselect.value]
                                //                       ['serid'],
                                //               'sempacknamevn':
                                //                   listService[indexselect.value]
                                //                       ['sempacknamevn']
                                //             });
                                //           }
                                //         } else {
                                //           var firstIt = mainCtrler
                                //               .listMainChooseService
                                //               .firstWhere((it) =>
                                //                   it['serid'] ==
                                //                   listService[indexselect.value]
                                //                       ['serid']);
                                //           mainCtrler.listMainChooseService
                                //               .remove(firstIt);
                                //         }
                                //       },
                                //       value: mainCtrler.listMainChooseService
                                //               .where((p0) =>
                                //                   p0['serid'] ==
                                //                   listService[index]['serid'])
                                //               .length >
                                //           0,
                                //     )),
                                title: textTemplate(
                                    title: listService[index]['sernamevn'],
                                    color: selectColor(index)),
                                subtitle: textTemplate(
                                    title: listService[index]['ser_grpname'],
                                    color: selectColor(index)),
                                trailing: wg_trailingDetail(
                                    onTap: () {
                                      indexselect.value = index;
                                    },
                                    witdth: Get.width * 0.3,
                                    color: selectColor(index),
                                    detailText: 'Giới thiệu'),
                              ),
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
              'Tìm dịch vụ',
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
                    controller: txtServiceName,
                    style: TextStyle(color: CommonConsts.prkColor),
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      enabledBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      suffix: IconButton(
                        onPressed: () {
                          Get_ServiceByName();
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
