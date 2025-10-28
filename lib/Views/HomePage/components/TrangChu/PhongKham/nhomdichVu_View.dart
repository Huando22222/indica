import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/PhongKham/chiTietNhomDichVu_View.dart';
import 'package:get/get.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';

class nhomDichVu_View extends StatefulWidget {
  nhomDichVu_View({Key? key}) : super(key: key);

  @override
  State<nhomDichVu_View> createState() => _nhomDichVu_ViewState();
}

class _nhomDichVu_ViewState extends State<nhomDichVu_View> {
  var Ultils = CommonFunts();

  var listGrpService = <dynamic>[].obs;

  var selectIndex = 0.obs;

  Future<dynamic> getListGrpService(PhongKhamController pkCltr) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await pkCltr.Get_ListGrp_Service();
    if (res.Succeeded) {
      listGrpService.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    PhongKhamController pkCltr = Get.put(PhongKhamController());

    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                keyLang.a_72_Nhom_dich_vu.tr,
                style: CommonConsts.TextStyle_Font01.copyWith(
                    color: Colors.white, fontSize: 22),
              ),
              centerTitle: true,
            ),
            body: FutureBuilder(
                future: getListGrpService(pkCltr),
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
                        itemCount: listGrpService.length,
                        itemBuilder: (context, index) {
                          String grpName =
                              listGrpService[index]["ser_grpname"].toString();
                          return Obx(() => Container(
                                decoration: CommonConsts.decorItemList(),
                                child: ListTile(
                                  onTap: () {
                                    selectIndex.value = index;
                                  },
                                  selected: selectIndex.value == index,
                                  selectedColor: Colors.green,
                                  title: Text(
                                    grpName,
                                    style:
                                        CommonConsts.TextStyle_Font01.copyWith(
                                            fontSize: 18),
                                  ),
                                  trailing: IconButton(
                                    icon: Icon(
                                      Icons.list_rounded,
                                      color: Colors.blue,
                                    ),
                                    onPressed: () {
                                      selectIndex.value = index;
                                      Get.to(() => chiTietNhomDichVu_View(),
                                          arguments: listGrpService[index]);
                                    },
                                  ),
                                ),
                              ));
                        }));
                  }
                })));
  }
}
