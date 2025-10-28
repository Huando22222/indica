import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:notus_to_html_to_notus/notus_to_html_to_notus.dart';
import 'package:zefyrka/zefyrka.dart';

class createRes_View extends StatefulWidget {
  createRes_View({Key? key}) : super(key: key);

  @override
  State<createRes_View> createState() => createRes_ViewState();
}

class createRes_ViewState extends State<createRes_View> {
  var zefyctrler = ZefyrController().obs;
  SignIn_Controller signCtrl = Get.find();

  var empId = "";
  var html = ''.obs;

  getHtmlRes() async {
    CommonConsts.showWaitData('Tai du lieu');
    khamBenhController bsCtrl;
    if (!Get.isRegistered<khamBenhController>())
      bsCtrl = Get.put(khamBenhController());
    else
      bsCtrl = Get.find();
    var res = await bsCtrl.Get_REP001_html(regserId: '');
    if (res.Succeeded) {
      html.value = res.Data;
      zefyctrler.value =
          ZefyrController(HtmlToNotus.getNotusFromHtml(html.value));
    }
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    var keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    getHtmlRes();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          flexibleSpace: Container(
            decoration: CommonConsts.decorAppbar,
          ),
          title: Center(child: Text('Soan kq')),
          actions: [
            IconButton(
                onPressed: () async {},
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
                  Obx(
                    () => ZefyrEditor(
                        maxHeight: Get.height * 0.88,
                        minHeight: (Get.height * 0.88) - keyboardHeight,
                        controller: zefyctrler.value),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
