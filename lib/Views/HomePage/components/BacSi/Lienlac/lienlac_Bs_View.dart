import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Services/http/httpCallVideo.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiController.dart';
import 'package:fomes_mobile/Views/HomePage/components/call_view.dart/outgoing_call.dart';
import 'package:fomes_mobile/Views/HomePage/components/call_view.dart/videocall_View.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class lienlac_Bs_View extends StatelessWidget {
  lienlac_Bs_View({Key? key}) : super(key: key);
  final listDoctor = [].obs;
  final selectIndex = 0.obs;
  final bacSiContrller bsCltr = Get.put(bacSiContrller());
  final SignIn_Controller sign = Get.find();
  GetListDoctor() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await bsCltr.Get_ListDoctor();
    if (res.Succeeded) {
      listDoctor.value = CommonFunts.TolowerAllkeys(res.Data);
    }
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    GetListDoctor();
    return SafeArea(
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Danh sách liên lạc'),
        body: Column(children: [
          Expanded(
              flex: 1,
              child:
                  _buildFindContact()), //dùng flex để chia giao diện, vd hiện tại chia làm 11 phần, text nhận 1 phần, list 9 phần
          Expanded(
            flex: 11,
            child: Obx(() => ListView.builder(
                itemCount: listDoctor.length,
                itemBuilder: (context, index) {
                  var it = listDoctor[index];
                  String name = it['emptitle'] + ' ' + it['empname'];
                  String chuyenkhoa = it['empqual'];
                  return ListTile(
                    onTap: () {
                      selectIndex.value = index;
                    },
                    title: textTemplate(
                      title: name,
                    ),
                    subtitle: textTemplate(title: chuyenkhoa),
                    trailing: Visibility(
                      visible: sign.EMPID.value != it['empid'].toString(),
                      child: IconButton(
                        onPressed: () async {
                          var userInfo = listDoctor.firstWhereOrNull(
                              (e) => e['username'] == sign.Username.value);
                          if (userInfo != null) {
                            selectIndex.value = index;

                            CommonConsts.showWaitData('Thiết lập cuộc gọi');
                            var response = await beginMeeting(
                                userId: userInfo['id'].toString(),
                                hostName: userInfo['id'].toString(),
                                callForId: listDoctor[selectIndex.value]
                                        ['id'] ??
                                    'chuacotaikhoan');
                            final body = json.decode(response!.body);
                            final meetId = body['data'];

                            validateMeeting(meetId, userInfo);
                          }
                        },
                        icon: Icon(
                          FontAwesomeIcons.squarePhoneFlip,
                          size: 30,
                          color: CommonConsts.prkColor,
                        ),
                      ),
                    ),
                  );
                })),
          )
        ]),
      ),
    );
  }

  void validateMeeting(String meetingId, var userInfo) async {
    try {
      var response = await joinMeeting(meetingId);
      var data = json.decode(response.body);
      if (data['message'] == 'Success') {
        // Get.to(() => outgoing_call(), arguments: {
        //   'user1': userInfo,
        //   'user2': listDoctor[selectIndex.value]
        // });
        CommonConsts.showdismiss();
      }
      // final meetingDetails = MeetingDetail.fromJson(data['data']);
      // gotoJoinScreen(meetingDetails, context);
    } catch (e) {
      CommonConsts.showdismiss();
      messageBox.show_nackbar(message: '"Invalid meeting Id"');
      // FormHelper.showSimpleAlertDialog(
      //     context, 'Video call app', "Invalid meeting Id", "OK", () {
      //   Navigator.of(context).pop();
      // });
    }
  }

  Widget _buildFindContact() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: Get.width - 70,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: CommonConsts.decirBorderTextField,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextFormField(
                    // focusNode: focusTextKH,
                    // controller: txtPtnname,
                    style: TextStyle(color: Colors.blue),
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      enabledBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      suffix: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          FontAwesomeIcons.searchengin,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
