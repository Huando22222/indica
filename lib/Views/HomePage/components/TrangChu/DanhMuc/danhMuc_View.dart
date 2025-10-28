import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/DanhMuc/danhMucDichVu_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/DanhMuc/danhMucGoi_View.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:get/get.dart';

class danhMuc_View extends StatelessWidget {
  danhMuc_View({Key? key}) : super(key: key);
  final selectindex = 0.obs;
  Color selectColor(int index) {
    if (selectindex.value == index) {
      return Colors.green;
    } else
      return CommonConsts.prkColor;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Danh mục'),
        body: ListView(
          children: [
            Obx(() => Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Container(
                    decoration: CommonConsts.decorItemList(),
                    child: ListTile(
                        onTap: () => selectindex.value = 0,
                        title: textTemplate(
                            title: 'Danh mục dịch vụ',
                            style: CommonConsts.TextStyle_Font01.copyWith(
                                color: selectColor(0), fontSize: 18)),
                        trailing: wg_trailingDetail(
                            witdth: 80,
                            onTap: () {
                              selectindex.value = 0;
                              Get.to(() => danhMucDichVu_View());
                            },
                            color: selectColor(0))),
                  ),
                )),
            Obx(() => Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Container(
                    decoration: CommonConsts.decorItemList(),
                    child: ListTile(
                        onTap: () => selectindex.value = 1,
                        title: textTemplate(
                            title: 'Gói dịch vụ',
                            style: CommonConsts.TextStyle_Font01.copyWith(
                                color: selectColor(1), fontSize: 18)),
                        trailing: wg_trailingDetail(
                            witdth: 80,
                            onTap: () {
                              selectindex.value = 1;
                              Get.to(() => danhMucGoi_View());
                            },
                            color: selectColor(1))),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
