// //import 'package:notustohtml/notustohtml.dart';
// import 'package:fomes_mobile/Consts/keyLang.dart';
// import 'package:fomes_mobile/Utils/CommonFuntions.dart';
// import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
// import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:html_editor_enhanced/html_editor.dart';
// import 'package:flutter/material.dart';
// import 'package:fomes_mobile/Consts/CommonConsts.dart';
// import 'package:get/get.dart';

// class taoKetQua_View extends StatelessWidget {
//   taoKetQua_View({Key? key}) : super(key: key);
//   // final zefy_Noidung = ZefyrController().obs;
//   // final zefy_KetQua = ZefyrController().obs;
//   final reverseScroll = false.obs;
//   final focusKetQua = FocusNode();
//   final focusNoiDung = FocusNode();
//   final html_controller = HtmlEditorController();

//   Commit_Result() async {
//     dynamic dataReg002 = Get.arguments;
//     if (dataReg002["regserid"].toString() != '') {
//       if (dataReg002["grptype"] == 0 || dataReg002["grptype"] == 1) {
//         khamBenhController kbcltr = Get.find();
//         // String cont_mobile =
//         //     NotusToHTML.getHtmlFromNotus(zefy_Noidung.value.document);
//         String cont_mobile = await html_controller.getText();
//         // String infer_mobile =
//         //     NotusToHTML.getHtmlFromNotus(zefy_KetQua.value.document);
//         String rtype = dataReg002["grptype"] == 1
//             ? "QAA"
//             : (dataReg002["grptype"] == 0 ? 'PRO' : '');
//         kbcltr.Commit_Report(
//             regserid: dataReg002["regserid"],
//             rtype: rtype,
//             cont_mobile: cont_mobile,
//             infer_mobile: null);
//         messageBox.show_nackbar(
//             message: keyLang.a_64_cap_nhat_thanh_cong.tr,
//             iconwarning: TypeIconWarning.info);
//       } else if (dataReg002["grptype"] == 1) {}
//     }
//   }

//   get_Report() async {
//     if (Get.arguments != null) {
//       dynamic dataReg002 = Get.arguments;
//       CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
//       khamBenhController kbCtrl = Get.find();
//       var res = await kbCtrl.Get_Report(regserid: dataReg002["regserid"]);
//       if (res.Succeeded) {
//         var rep = CommonFunts.convertTolowerAllkeys(res.Data);
//         try {
//           if (rep['cont_mobile'] != '') {
//             // String res = rep['cont_mobile']
//             //     .toString()
//             //     .replaceAll(RegExp(r"<[^>]*>"), '');
//             // NotusDocument doc = NotusDocument();
//             // doc.insert(0, res.trim());
//             // zefy_Noidung.value = ZefyrController(doc);

//             String html = rep['cont_mobile'].toString();
//             html_controller.insertHtml(html);
//           }
//           if (rep['infer_mobile'] != '') {
//             // String res = rep['infer_mobile']
//             //     .toString()
//             //     .replaceAll(RegExp(r"<[^>]*>"), '');
//             // NotusDocument doc = NotusDocument();
//             // doc.insert(0, res.trim());
//             // zefy_KetQua.value = ZefyrController(doc);
//           }
//         } catch (e) {
//           print(e);
//         }
//       }
//       CommonConsts.showdismiss();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
//     focusKetQua.addListener(
//       () {
//         reverseScroll.value = true;
//       },
//     );
//     focusNoiDung.addListener(() {
//       reverseScroll.value = false;
//     });
//     get_Report();
//     return SafeArea(
//       child: GestureDetector(
//         onTap: FocusManager.instance.primaryFocus?.unfocus,
//         child: Scaffold(
//           appBar: CommonConsts.appBarTemplate(
//               title: 'Kết quả: ' + Get.arguments['sernamevn'],
//               action: [
//                 IconButton(
//                     onPressed: () {
//                       // String cont = zefy_Noidung.value.document.toPlainText();
//                       // String refer = zefy_KetQua.value.document.toPlainText();
//                       //if (cont.trim() != '' || refer.trim() != '') {
//                       Commit_Result();
//                       // } else {
//                       //   messageBox.default_alert(
//                       //       title: keyLang.a_53_Thong_Bao.tr,
//                       //       Content: textTemplate(
//                       //           title: 'Chưa có nội dung kết quả!'));
//                       // }
//                     },
//                     icon: Icon(
//                       FontAwesomeIcons.floppyDisk,
//                       size: 30,
//                     ))
//               ]),
//           body: Obx(() => SingleChildScrollView(
//                 reverse: reverseScroll.value,
//                 keyboardDismissBehavior:
//                     ScrollViewKeyboardDismissBehavior.onDrag,
//                 child: Container(
//                   height: Get.height - 80,
//                   child: Column(
//                     children: [
//                       _buildNoiDung(),
//                       // _buildKetQua()
//                     ],
//                   ),
//                 ),
//               )),
//         ),
//       ),
//     );
//   }

//   _buildNoiDung() {
//     return Container(
//       height: Get.height * 0.88,
//       child: Column(
//         children: [
//           // Padding(
//           //   padding: const EdgeInsets.all(5.0),
//           //   child: Container(
//           //     decoration: CommonConsts.decorPanelFunctionTop(),
//           //     child: Padding(
//           //       padding: const EdgeInsets.all(8.0),
//           //       child: Row(
//           //         children: [
//           //           textTemplate(title: 'Nội dung:', fontsize: 18),
//           //         ],
//           //       ),
//           //     ),
//           //   ),
//           // ),
//           // ZefyrToolbar.basic(
//           //   controller: zefy_Noidung.value,
//           //   hideUnderLineButton: true,
//           //   hideItalicButton: true,
//           //   hideCodeBlock: true,
//           //   hideLink: true,
//           //   hideHeadingStyle: true,
//           //   hideHorizontalRule: true,
//           // ),
//           Expanded(
//               child: Container(
//             color: Colors.lightBlue.withOpacity(0.2),
//             child: Padding(
//               padding: const EdgeInsets.all(3.0),
//               child: SingleChildScrollView(
//                 child: HtmlEditor(
//                   controller: html_controller, //required
//                   htmlEditorOptions: HtmlEditorOptions(
//                       shouldEnsureVisible: false, autoAdjustHeight: true
//                       //initialText: "<p>text content initial, if any</p>",
//                       ),
//                   // htmlToolbarOptions: HtmlToolbarOptions(
//                   //     toolbarPosition: ToolbarPosition.belowEditor,
//                   //     //toolbarItemHeight: 25,
//                   //     toolbarType: ToolbarType.nativeGrid),
//                   otherOptions: OtherOptions(height: Get.height * 0.8),
//                 ),
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
