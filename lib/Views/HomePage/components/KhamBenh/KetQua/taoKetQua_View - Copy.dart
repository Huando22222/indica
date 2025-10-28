//import 'package:notustohtml/notustohtml.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:notus_to_html_to_notus/notus_to_html_to_notus.dart';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:get/get.dart';
import 'package:zefyrka/zefyrka.dart';

class taoKetQua_View extends StatelessWidget {
  taoKetQua_View({Key? key}) : super(key: key);
  final zefy_Noidung = ZefyrController().obs;
  final zefy_KetQua = ZefyrController().obs;

  final reverseScroll = false.obs;
  final focusKetQua = FocusNode();
  final focusNoiDung = FocusNode();
  Commit_Result() {
    dynamic dataReg002 = Get.arguments;
    if (dataReg002["regserid"].toString() != '') {
      if (dataReg002["grptype"] == 0 || dataReg002["grptype"] == 1) {
        khamBenhController kbcltr = Get.find();
        String cont_mobile =
            NotusToHTML.getHtmlFromNotus(zefy_Noidung.value.document);
        String infer_mobile =
            NotusToHTML.getHtmlFromNotus(zefy_KetQua.value.document);
        String rtype = dataReg002["grptype"] == 1
            ? "QAA"
            : (dataReg002["grptype"] == 0 ? 'PRO' : '');
        kbcltr.Commit_Report(
            regserid: dataReg002["regserid"],
            rtype: rtype,
            cont_mobile: cont_mobile,
            infer_mobile: infer_mobile);
        messageBox.show_nackbar(
            message: keyLang.a_64_cap_nhat_thanh_cong.tr,
            iconwarning: TypeIconWarning.info);
      }
    }
  }

  get_Report() async {
    if (Get.arguments != null) {
      dynamic dataReg002 = Get.arguments;
      CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
      khamBenhController kbCtrl = Get.find();
      var res = await kbCtrl.Get_Report(regserid: dataReg002["regserid"]);
      if (res.Succeeded) {
        var rep = CommonFunts.convertTolowerAllkeys(res.Data);
        try {
          if (rep['cont_mobile'] != '') {
            String res = rep['cont_mobile']
                .toString()
                .replaceAll(RegExp(r"<[^>]*>"), '');
            NotusDocument doc = NotusDocument();
            doc.insert(0, res.trim());
            zefy_Noidung.value = ZefyrController(doc);
          }
          if (rep['infer_mobile'] != '') {
            String res = rep['infer_mobile']
                .toString()
                .replaceAll(RegExp(r"<[^>]*>"), '');
            NotusDocument doc = NotusDocument();
            doc.insert(0, res.trim());
            zefy_KetQua.value = ZefyrController(doc);
          }
        } catch (e) {
          print(e);
        }
      }
      CommonConsts.showdismiss();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    focusKetQua.addListener(
      () {
        reverseScroll.value = true;
      },
    );
    focusNoiDung.addListener(() {
      reverseScroll.value = false;
    });
    get_Report();
    return SafeArea(
      child: GestureDetector(
        onTap: FocusManager.instance.primaryFocus?.unfocus,
        child: Scaffold(
          appBar: CommonConsts.appBarTemplate(
              title: 'Kết quả: ' + Get.arguments['sernamevn'],
              action: [
                IconButton(
                    onPressed: () {
                      String cont = zefy_Noidung.value.document.toPlainText();
                      String refer = zefy_KetQua.value.document.toPlainText();
                      if (cont.trim() != '' || refer.trim() != '') {
                        Commit_Result();
                      } else {
                        messageBox.show_nackbar(
                            message: 'Chưa có nội dung kết quả!');
                      }
                    },
                    icon: Icon(
                      Icons.save_alt,
                      size: 30,
                    ))
              ]),
          body: Obx(() => SingleChildScrollView(
                reverse: reverseScroll.value,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Container(
                  height: Get.height - 80,
                  child: Column(
                    children: [_buildNoiDung(), _buildKetQua()],
                  ),
                ),
              )),
        ),
      ),
    );
  }

  _buildNoiDung() {
    return Container(
      height: Get.height * 0.45,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
              decoration: CommonConsts.decorPanelFunctionTop(),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    textTemplate(title: 'Nội dung:', fontsize: 18),
                  ],
                ),
              ),
            ),
          ),
          // ZefyrToolbar.basic(
          //   controller: zefy_Noidung.value,
          //   hideUnderLineButton: true,
          //   hideItalicButton: true,
          //   hideCodeBlock: true,
          //   hideLink: true,
          //   hideHeadingStyle: true,
          //   hideHorizontalRule: true,
          // ),
          Expanded(
              child: Container(
            color: Colors.lightBlue.withOpacity(0.2),
            child: Padding(
              padding: const EdgeInsets.all(8.0),

              // child: Obx(() => ZefyrEditor(
              //       focusNode: focusNoiDung,
              //       controller: zefy_Noidung.value,
              //       readOnly: false,
              //     )),
            ),
          ))
        ],
      ),
    );
  }

  _buildKetQua() {
    return Expanded(
        child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
            decoration: CommonConsts.decorPanelFunctionTop(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                  height: 20,
                  child: Row(
                    children: [
                      textTemplate(title: 'Kết luận:', fontsize: 18),
                    ],
                  )),
            ),
          ),
        ),
        Expanded(
            child: Container(
          color: Colors.lightBlue.withOpacity(0.2),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Obx(() => ZefyrEditor(
                  focusNode: focusKetQua,
                  controller: zefy_KetQua.value,
                  readOnly: false,
                )),
          ),
        ))
      ],
    ));
  }
}
