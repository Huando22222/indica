import 'package:flutter/material.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/DatLichHen/datLichHenBacSiController.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/DatLichHen/taoLichHenBacSi.dart';
import 'package:get/get.dart';

class lichHenBacSi extends StatelessWidget {
  lichHenBacSi({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.lazyPut<datLichHenBacSiController>(() => datLichHenBacSiController());
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Center(child: Text("Lich Kham Bac Si")),
          actions: [
            IconButton(
                onPressed: () {
                  Get.to(taoLichHenBacSi());
                },
                icon: Icon(
                  Icons.add,
                ))
          ],
        ),
        body: ListView(
          children: [
            ListTile(
              title: Text("Ngay 20/12/2022"),
              subtitle: Text("Yeu cau: Kham noi tong qua"),
            )
          ],
        ),
      ),
    );
  }
}
