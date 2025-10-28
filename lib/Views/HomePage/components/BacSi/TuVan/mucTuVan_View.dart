import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/TuVan/xemNoiDungTuVan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';

class mucTuVan_View extends StatefulWidget {
  mucTuVan_View({Key? key}) : super(key: key);

  @override
  State<mucTuVan_View> createState() => _mucTuVan_ViewState();
}

class _mucTuVan_ViewState extends State<mucTuVan_View> {
  var listTuVan = <Map>[].obs;

  var nhomTuVan = "".obs;
  var selectIndex = 0.obs;
  CommonFunts utils = CommonFunts();

  GetMucListTuVan() async {
    bacSiContrller bsCtrl = Get.find();
    var res = await bsCtrl.GetList_DetailConsultant(
        Get.arguments["clsid"].toString());
    nhomTuVan.value = Get.arguments["clsname"].toString();
    if (res.Succeeded) {
      listTuVan.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
            title: Obx(() => Text(
                  nhomTuVan.value,
                  style: CommonConsts.TextStyle_Font01.copyWith(
                      color: Colors.white, fontSize: 22),
                )),
            centerTitle: true,
            flexibleSpace: Container(
              decoration: CommonConsts.decorAppbar,
            )),
        body: FutureBuilder(
          future: GetMucListTuVan(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: const CircularProgressIndicator.adaptive());
            } else if (snapshot.hasError) {
              return Center(
                child: Text('Error'),
              );
            } else {
              return ListView.builder(
                itemCount: listTuVan.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Container(
                      decoration: CommonConsts.decorItemList(),
                      child: ListTile(
                        onTap: () {
                          selectIndex.value = index;
                        },
                        title: Text(
                          listTuVan[index]['dclsname'],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        trailing: Visibility(
                          visible: listTuVan[index]['content'],
                          child: IconButton(
                            onPressed: () {
                              Get.to(() => xemNoiDungTuVan(),
                                  arguments: listTuVan[index]);
                            },
                            icon: Icon(
                              Icons.document_scanner,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
