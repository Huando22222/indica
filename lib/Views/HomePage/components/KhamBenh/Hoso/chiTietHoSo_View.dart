import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultService_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:get/get.dart';

class chiTietHoSo_View extends StatefulWidget {
  chiTietHoSo_View({Key? key}) : super(key: key);

  @override
  State<chiTietHoSo_View> createState() => _chiTietHoSo_ViewState();
}

class _chiTietHoSo_ViewState extends State<chiTietHoSo_View> {
  var listDichVu = <dynamic>[].obs;
  var indexSelect = 0.obs;
  CommonFunts utils = CommonFunts();
  khamBenhController kbCltr = khamBenhController();
  getListDichVu() async {
    CommonConsts.showWaitData('Tai du lieu');
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    kbCltr = Get.find();
    var res = await kbCltr.Get_ListREG002(regId: Get.arguments);
    if (res.Succeeded) {
      listDichVu.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            keyLang.a_52_Dich_Vu.tr,
            style: CommonConsts.TextStyle_Font01.copyWith(
                color: Colors.white, fontSize: 22),
          ),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: CommonConsts.decorAppbar,
          ),
        ),
        body: Column(
          children: [
            FutureBuilder(
              future: getListDichVu(),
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
                  return Expanded(
                    child: ListView.builder(
                      itemCount: listDichVu.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          decoration: CommonConsts.decorItemList(),
                          child: Obx(
                            () => ListTile(
                              onTap: () => indexSelect.value = index,
                              selected: index == indexSelect.value,
                              selectedColor: Colors.green,
                              title: Text(
                                listDichVu[index]["sernamevn"],
                                style: CommonConsts.TextStyle_titileListView,
                              ),
                              subtitle: Text(
                                listDichVu[index]["ser_grpname"],
                                style: CommonConsts.TextStyle_SubtitileListView,
                              ),
                              trailing: IconButton(
                                onPressed: () {
                                  indexSelect.value = index;
                                  Get.to(() => resultService_View(),
                                      arguments: listDichVu[index]["regserid"]);
                                },
                                icon: Icon(
                                  Icons.view_timeline_outlined,
                                  size: 30,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
