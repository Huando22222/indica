import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/PhongKham/chiTietGoiDichVu_View.dart';
import 'package:get/get.dart';

class goiDichVu_View extends StatefulWidget {
  goiDichVu_View({Key? key}) : super(key: key);

  @override
  State<goiDichVu_View> createState() => _goiDichVu_ViewState();
}

class _goiDichVu_ViewState extends State<goiDichVu_View> {
  var Ultils = CommonFunts();

  var listSem001 = <dynamic>[].obs;

  var selectIndex = 0.obs;

  Future<dynamic> getListSem001(PhongKhamController pkCltr) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await pkCltr.Get_ListSem001();
    if (res.Succeeded)
      listSem001.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    PhongKhamController pkCltr = Get.put(PhongKhamController());
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: Text(keyLang.a_51_Goi_Dich_Vu.tr,
                  style: CommonConsts.TextStyle_Font01.copyWith(
                      color: Colors.white, fontSize: 22)),
              centerTitle: true,
            ),
            body: FutureBuilder(
                future: getListSem001(pkCltr),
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
                        itemCount: listSem001.length,
                        itemBuilder: (context, index) {
                          String grpName =
                              listSem001[index]["sempacknamevn"].toString();
                          return Obx(() => Container(
                                decoration: CommonConsts.decorItemList(),
                                child: ListTile(
                                  onTap: () {
                                    selectIndex.value = index;
                                  },
                                  selected: selectIndex.value == index,
                                  selectedColor: Colors.green,
                                  title: Text(grpName,
                                      style: CommonConsts.TextStyle_Font01
                                          .copyWith(fontSize: 18)),
                                  trailing: IconButton(
                                    icon: Icon(
                                      Icons.list_rounded,
                                      color: Colors.blue,
                                    ),
                                    onPressed: () {
                                      selectIndex.value = index;
                                      Get.to(() => chiTietGoiDichVu_View(),
                                          arguments: listSem001[index]);
                                    },
                                  ),
                                ),
                              ));
                        }));
                  }
                })));
  }
}
