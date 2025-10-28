import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/PhatDoDieuTri/chiTietPhatDo_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:get/get.dart';

class phatDoDieuTri_View extends StatefulWidget {
  phatDoDieuTri_View({Key? key}) : super(key: key);

  @override
  State<phatDoDieuTri_View> createState() => _phatDoDieuTri_ViewState();
}

class _phatDoDieuTri_ViewState extends State<phatDoDieuTri_View> {
  var listDieuTri = <dynamic>[].obs;
  var indexSelect = 0.obs;
  CommonFunts utils = CommonFunts();

  getLichDieuTri() async {
    khamBenhController kbCltr = Get.find();
    indexSelect.value = 0;
    var res = await kbCltr.Get_LichDieuTri();
    if (res.Succeeded) {
      listDieuTri.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: Text(keyLang.a_46_Phat_do_dieu_tri.tr,
            style: CommonConsts.TextStyle_Font01),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CommonConsts.decorAppbar,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: getLichDieuTri(),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                return ListView.builder(
                  itemCount: listDieuTri.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Obx(
                      () => ListTile(
                        selected: index == indexSelect.value,
                        onTap: () {
                          indexSelect.value = index;
                        },
                        selectedColor: Colors.green,
                        title: Text(
                          listDieuTri[index]["ctrname"],
                          style: CommonConsts.TextStyle_titileListView,
                        ),
                        subtitle: Text(
                            listDieuTri[index]["ctrid"].toString().substring(4),
                            style: CommonConsts.TextStyle_SubtitileListView),
                        trailing: IconButton(
                            onPressed: () {
                              indexSelect.value = index;
                              Get.to(() => chiTietPhatDo_View(),
                                  arguments:
                                      listDieuTri[index]["ctrid"].toString());
                            },
                            icon: Icon(
                              Icons.list,
                            )),
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    ));
  }
}
