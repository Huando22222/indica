// import 'package:flutter/material.dart';
// import 'package:fomes_mobile/Consts/CommonConsts.dart';
// import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
// import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
// import 'package:get/get.dart';
// //import 'package:zefyrka/zefyrka.dart';
// import 'package:html_editor_enhanced/html_editor.dart';

// class createResult_View extends StatefulWidget {
//   createResult_View({Key? key}) : super(key: key);

//   @override
//   State<createResult_View> createState() => createResult_ViewState();
// }

// class createResult_ViewState extends State<createResult_View> {
//   //var zefyctrler = ZefyrController().obs;
//   SignIn_Controller signCtrl = Get.find();
//   HtmlEditorController controller = HtmlEditorController();

//   var empId = "";
//   var html = ''.obs;

//   Future<String> getHtmlRes() async {
//     CommonConsts.showWaitData('Tai du lieu');
//     khamBenhController bsCtrl;
//     if (!Get.isRegistered<khamBenhController>())
//       bsCtrl = Get.put(khamBenhController());
//     else
//       bsCtrl = Get.find();
//     var res = await bsCtrl.Get_REP001_html(regserId: '');
//     if (res.Succeeded) {
//       html.value = res.Data;
//       // zefyctrler.value =
//       //     ZefyrController(HtmlToNotus.getNotusFromHtml(html.value));
//       return html.value;
//     }
//     CommonConsts.showdismiss();
//     return '';
//   }

//   @override
//   Widget build(BuildContext context) {
//     // getHtmlRes();
//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(
//           flexibleSpace: Container(
//             decoration: CommonConsts.decorAppbar,
//           ),
//           title: Center(child: Text('Soan kq')),
//           actions: [
//             IconButton(
//                 onPressed: () async {},
//                 icon: Icon(
//                   Icons.save_alt_outlined,
//                   color: Colors.white,
//                   size: 30,
//                 ))
//           ],
//         ),
//         body: Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 reverse: true,
//                 keyboardDismissBehavior:
//                     ScrollViewKeyboardDismissBehavior.onDrag,
//                 children: [
//                   FutureBuilder(
//                     future: getHtmlRes(),
//                     builder: (BuildContext context, AsyncSnapshot snapshot) {
//                       if (snapshot.hasData) {
//                         controller.insertHtml(snapshot.data);
//                         return HtmlEditor(
//                           controller: controller, //required
//                           htmlEditorOptions: HtmlEditorOptions(
//                             hint: "Your text here...",
//                             //initalText: "text content initial, if any",
//                           ),
//                           otherOptions: OtherOptions(
//                             height: 400,
//                           ),
//                         );
//                       } else
//                         return Text('no data');
//                     },
//                   ),

//                   // Obx(() =>
//                   // () => ZefyrEditor(
//                   //     maxHeight: Get.height * 0.88,
//                   //     minHeight: (Get.height * 0.88) - keyboardHeight,
//                   //     controller: zefyctrler.value),
//                   // ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
