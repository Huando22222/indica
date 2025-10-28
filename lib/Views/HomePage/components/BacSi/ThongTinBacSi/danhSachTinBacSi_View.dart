import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/LichLamViecBacSi/lichLamViecBacSi_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/ThongTinBacSi/thongTinBacSi_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiController.dart';
import 'package:get/get.dart';

class danhSachTinBacSi_View extends StatefulWidget {
  danhSachTinBacSi_View({Key? key}) : super(key: key);

  @override
  State<danhSachTinBacSi_View> createState() => _danhSachTinBacSi_ViewState();
}

class _danhSachTinBacSi_ViewState extends State<danhSachTinBacSi_View> {
  CommonFunts Utils = CommonFunts();

  var listDoctor = <dynamic>[].obs;

  bacSiContrller bsCltr = Get.put(bacSiContrller());

  GetListDoctor() async {
    var res = await bsCltr.Get_ListDoctor();
    if (res.Succeeded) {
      listDoctor.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Danh sach bac si')),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          TextFormField(
            decoration: CommonConsts.textDecor
                .copyWith(hintText: 'Nhap bac si can tim'),
          ),
          Expanded(
              child: FutureBuilder(
                  future: GetListDoctor(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                          child: const CircularProgressIndicator.adaptive());
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text('Error'),
                      );
                    } else {
                      return ListView.builder(
                        padding: EdgeInsets.only(top: 10, bottom: 10),
                        itemCount: listDoctor.length,
                        itemBuilder: (context, index) {
                          return _builtItemListViewBS(listDoctor[index]);
                        },
                      );
                    }
                  }))
        ],
      ),
    ));
  }

  ListTile _builtItemListViewBS(Map<String, dynamic> data) {
    return ListTile(
      leading: data["emppic"] == null
          ? Image.asset(
              AppImage.logoFomes,
              width: 70,
              height: 200,
            )
          : SizedBox(
              child: Utils.imageFromBase64String(data["emppic"].toString()),
              width: 70,
              height: 200,
            ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Bac si:' + data["empname"]),
          Text('Chuc danh:' + data["emptitle"]),
          Text('Chuyen khoa:' + data["empqual"]),
          Text('CCHN:' + data["certificate"]),
        ],
      ),
      trailing: IconButton(
        icon: Icon(
          Icons.dehaze_outlined,
          color: Colors.blue,
        ),
        onPressed: () {
          if (Get.arguments == null)
            Get.to(() => thongTinBacSi_View(), arguments: data);
          else
            Get.to(() => lichLamViecBacSi_View(), arguments: data);
        },
      ),
    );
  }
}
