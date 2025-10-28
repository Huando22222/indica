import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class chiTietNhomDichVu_View extends StatefulWidget {
  chiTietNhomDichVu_View({Key? key}) : super(key: key);

  @override
  State<chiTietNhomDichVu_View> createState() => _chiTietNhomDichVu_ViewState();
}

class _chiTietNhomDichVu_ViewState extends State<chiTietNhomDichVu_View> {
  var Ultils = CommonFunts();

  var listService = <dynamic>[].obs;

  var selectIndex = 0.obs;

  Future<dynamic> getListService(PhongKhamController pkCltr) async {
    CommonConsts.showWaitData('Tai du lieu');
    var res =
        await pkCltr.Get_ListService(Get.arguments["ser_grpid"].toString());
    if (res.Succeeded)
      listService.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    ;
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    PhongKhamController pkCltr = Get.find();
    //SignIn_Controller sign = Get.find();
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                Get.arguments["ser_grpname"].toString(),
                style: CommonConsts.TextStyle_Font01.copyWith(
                    color: Colors.white, fontSize: 22),
              ),
              centerTitle: true,
            ),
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
                          var donGia = NumberFormat.decimalPattern()
                              .format(listService[index]["sertotal"]);
                          return Obx(() => Container(
                                decoration: CommonConsts.decorItemList(),
                                child: ListTile(
                                  onTap: () {
                                    selectIndex.value = index;
                                  },
                                  selected: selectIndex.value == index,
                                  selectedColor: Colors.green,
                                  title: Text(
                                    serName,
                                    style:
                                        CommonConsts.TextStyle_Font01.copyWith(
                                            fontSize: 18),
                                  ),
                                  subtitle: Text('Đơn giá: $donGia',
                                      style:
                                          CommonConsts.TextStyle_Font01_Regular
                                              .copyWith(fontSize: 15)),
                                  trailing: IconButton(
                                    icon: Icon(
                                      Icons.app_registration_rounded,
                                      color: Colors.blue,
                                    ),
                                    onPressed: () {},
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
