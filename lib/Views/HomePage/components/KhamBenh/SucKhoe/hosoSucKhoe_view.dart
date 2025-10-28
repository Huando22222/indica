import 'package:flutter/material.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/SucKhoe/chiSoCoThe_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';

class hosoSucKhoe_view extends StatelessWidget {
  hosoSucKhoe_view({Key? key}) : super(key: key);
  final listHoSo = <dynamic>[].obs;
  final utils = CommonFunts();
  getListHoSo() async {
    khamBenhController kbCltr = Get.find();
    var fDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).toString();
    var tDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).toString();
    var res = await kbCltr.Get_ListREG001(fDate: fDate, tDate: tDate);
    if (res.Succeeded) {
      listHoSo.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    Get.put(khamBenhController());
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Center(child: Text('Hồ sơ đăng ký')),
        ),
        body: Column(
          children: [
            FutureBuilder(
              future: getListHoSo(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                      child: const CircularProgressIndicator.adaptive());
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Error'),
                  );
                } else {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: listHoSo.length,
                      itemBuilder: (BuildContext context, int index) {
                        return ListTile(
                          title: Text(listHoSo[index]["ptnname"]),
                          subtitle: Text(
                            listHoSo[index]["regid"],
                          ),
                          trailing: IconButton(
                              onPressed: () {
                                Get.to(chiSoCoThe_View(),
                                    arguments: listHoSo[index]["regid"]);
                              },
                              icon: Icon(
                                Icons.list,
                                color: Colors.blue,
                              )),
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
