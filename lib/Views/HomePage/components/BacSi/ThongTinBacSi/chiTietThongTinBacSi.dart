import 'package:flutter/material.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/ThongTinBacSi/editSummaryDoctor_View.dart';
import 'package:get/get.dart';
import 'package:zefyrka/zefyrka.dart';

class chiTietThongTinBacSi_View extends StatefulWidget {
  chiTietThongTinBacSi_View({Key? key}) : super(key: key);

  @override
  State<chiTietThongTinBacSi_View> createState() =>
      _chiTietThongTinBacSi_ViewState();
}

class _chiTietThongTinBacSi_ViewState extends State<chiTietThongTinBacSi_View> {
  final pkCtrl = Get.put(PhongKhamController());

  var ctrler = ZefyrController();

  final doctorName = "".obs;

  getInfoDoctor() async {
    if (Get.arguments is Map) {
      doctorName.value = (Get.arguments as Map)["emptitle"] +
          ' ' +
          (Get.arguments as Map)["empname"];
      var res =
          await pkCtrl.Get_InfoDoctor(username: Get.arguments["username"]);
      if (res.Succeeded) {
        var summary = res.Data["summary"];
        if (summary != null) {
          NotusDocument doc = NotusDocument();
          doc.insert(0, summary);
          ctrler = ZefyrController(doc);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: Center(child: Obx(() => Text(doctorName.value))),
        actions: [
          IconButton(
              onPressed: () {
                var empData = Get.arguments;
                empData["summary"] = ctrler.document.toPlainText();
                Get.to(editSummaryDoctor_View(), arguments: Get.arguments);
              },
              icon: Icon(Icons.edit))
        ],
      ),
      body: Column(
        children: [
          Expanded(
              child: FutureBuilder(
                  future: getInfoDoctor(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                          child: const CircularProgressIndicator.adaptive());
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text('Error'),
                      );
                    } else {
                      return ListView(
                        reverse: true,
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        children: [
                          ZefyrEditor(
                            maxHeight: Get.height * 0.88,
                            minHeight: (Get.height * 0.88) - keyboardHeight,
                            controller: ctrler,
                            readOnly: true,
                          ),
                        ],
                      );
                    }
                  })),
        ],
      ),
    ));
  }
}
