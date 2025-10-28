import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:zefyrka/zefyrka.dart';

class editSummaryDoctor_View extends StatefulWidget {
  editSummaryDoctor_View({Key? key}) : super(key: key);

  @override
  State<editSummaryDoctor_View> createState() => _editSummaryDoctor_ViewState();
}

class _editSummaryDoctor_ViewState extends State<editSummaryDoctor_View> {
  var ctrler = ZefyrController();
  SignIn_Controller signCtrl = Get.find();

  var empId = "";

  @override
  Widget build(BuildContext context) {
    var keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    bacSiContrller bsCtrl;
    if (!Get.isRegistered<bacSiContrller>())
      bsCtrl = Get.put(bacSiContrller());
    else
      bsCtrl = Get.find();
    if (Get.arguments != null) {
      var summary = (Get.arguments['summary']);
      empId = (Get.arguments['empid']);
      NotusDocument doc = NotusDocument();
      if (summary != null) doc.insert(0, summary);
      ctrler = ZefyrController(doc);
    }
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: CommonConsts.decorAppbar,
          ),
          title: Text(
            keyLang.a_94_LyLichTrichNgang.tr,
            style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                color: Colors.white, fontSize: 22),
          ),
          centerTitle: true,
          actions: [
            IconButton(
                onPressed: () async {
                  CommonConsts.showWaitData(keyLang.a_71_Cap_nhat_du_lieu.tr);
                  var doc = ctrler.document.toPlainText();
                  var res = await bsCtrl.Update_SummaryDoctor(empId, doc);
                  if (res.Succeeded) {
                    CommonConsts.showdismiss();
                    messageBox.show_nackbar(
                        message: keyLang.a_64_cap_nhat_thanh_cong.tr,
                        iconwarning: TypeIconWarning.info);
                  } else {
                    CommonConsts.showdismiss();
                  }
                },
                icon: Icon(
                  FontAwesomeIcons.floppyDisk,
                  color: Colors.white,
                  size: 30,
                ))
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                reverse: true,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                children: [
                  ZefyrEditor(
                      maxHeight: Get.height * 0.88,
                      minHeight: (Get.height * 0.88) - keyboardHeight,
                      controller: ctrler),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
