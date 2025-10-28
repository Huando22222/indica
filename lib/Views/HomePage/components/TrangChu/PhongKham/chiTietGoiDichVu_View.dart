import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class chiTietGoiDichVu_View extends StatefulWidget {
  chiTietGoiDichVu_View({Key? key}) : super(key: key);

  @override
  State<chiTietGoiDichVu_View> createState() => _chiTietGoiDichVu_ViewState();
}

class _chiTietGoiDichVu_ViewState extends State<chiTietGoiDichVu_View> {
  var Ultils = CommonFunts();

  var listService = <dynamic>[].obs;

  var selectIndex = 0.obs;

  Future<dynamic> getListService(PhongKhamController pkCltr) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res =
        await pkCltr.Get_ListSem002(Get.arguments["sempackid"].toString());
    if (res.Succeeded)
      listService.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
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
    PhongKhamController pkCltr = Get.find();
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
                title: Text(Get.arguments["sempacknamevn"].toString(),
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: Colors.white, fontSize: 22)),
                centerTitle: true),
            body: FutureBuilder(
              future: getListService(pkCltr),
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
                  return Obx(() => ListView.builder(
                        itemCount: listService.length,
                        itemBuilder: (BuildContext context, int index) {
                          String serName = listService[index]["sernamevn"];
                          int semnotime = listService[index]["semnotime"];
                          var semTotal = NumberFormat.decimalPattern()
                              .format(listService[index]["semtotal"]);
                          return Obx(() => Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: Container(
                                  decoration: CommonConsts.decorItemList(),
                                  child: SizedBox(
                                    height: 80,
                                    child: ListTile(
                                      onTap: () {
                                        selectIndex.value = index;
                                      },
                                      selected: selectIndex.value == index,
                                      //selectedColor: Colors.green,
                                      title: Text(serName,
                                          style: CommonConsts.TextStyle_Font01
                                              .copyWith(
                                                  color: selectColor(index))),
                                      subtitle: Text(
                                          'Số lần: $semnotime   ' +
                                              'Đơn giá: $semTotal',
                                          style: CommonConsts
                                                  .TextStyle_Font01_Regular
                                              .copyWith(fontSize: 15)),
                                      trailing: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          wg_trailingDetail(
                                              onTap: () {
                                                selectIndex.value = index;
                                              },
                                              witdth: 90,
                                              detailText: 'Giới thiệu')
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ));
                        },
                      ));
                }
              },
            )));
  }
}
