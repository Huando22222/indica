import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/TuVan/mucTuVan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiController.dart';

import 'package:get/get.dart';

class nhomTuVan_View extends StatefulWidget {
  nhomTuVan_View({Key? key}) : super(key: key);

  @override
  State<nhomTuVan_View> createState() => _nhomTuVan_ViewState();
}

class _nhomTuVan_ViewState extends State<nhomTuVan_View> {
  var listTuVan = <Map>[].obs;

  var selectIndex = 0.obs;

  CommonFunts utils = CommonFunts();

  GetListTuVan() async {
    bacSiContrller bsCtrl = Get.find();
    var res = await bsCtrl.GetList_Consultant();
    if (res.Succeeded) {
      listTuVan.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    Get.put(bacSiContrller());
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            keyLang.a_90_Tu_van.tr,
            style: CommonConsts.TextStyle_Font01.copyWith(
                color: Colors.white, fontSize: 22),
          ),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: CommonConsts.decorAppbar,
          ),
        ),
        body: FutureBuilder(
          future: GetListTuVan(),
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
                        title: Text(
                          listTuVan[index]["clsname"],
                          style: CommonConsts.TextStyle_Font01.copyWith(
                              fontSize: 18),
                        ),
                        trailing: IconButton(
                            onPressed: () {
                              selectIndex.value = index;
                              Get.to(mucTuVan_View(),
                                  arguments: listTuVan[selectIndex.value]);
                            },
                            icon: Icon(
                              Icons.list,
                              color: Colors.blue,
                            )),
                        onTap: () {
                          selectIndex.value = index;
                        },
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
