import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultServiceXetNghiem_ChuaXacNhan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class xacNhanKetQua_View extends StatelessWidget {
  xacNhanKetQua_View({Key? key}) : super(key: key);
  final txtDate = TextEditingController();
  final lstReg02 = [].obs;
  khamBenhController kbCtrl = Get.find();
  SignIn_Controller sign = Get.find();
  Get_listReg002() async {
    String date = CommonFunts.convertDateString(txtDate.text);
    if (date != '') {
      var res = await kbCtrl.Get_SerSignR2ByDateForDoctor(date: date);
      if (res.Succeeded) {
        lstReg02.value = CommonFunts.TolowerAllkeys(res.Data as List);
      }
    }
    FocusManager.instance.primaryFocus?.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    txtDate.text = CommonFunts.toDateTime(DateTime.now());
    Get_listReg002();
    return SafeArea(
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Xác nhận kết quả'),
        body: Column(
          children: [
            _buildTextNgayKham(context),
            Expanded(
                child: Obx(() => ListView.builder(
                    itemCount: lstReg02.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: textTemplate(
                            title: lstReg02[index]['ptnname'] +
                                ' - ' +
                                lstReg02[index]['regid']
                                    .toString()
                                    .substring(4)),
                        subtitle: textTemplate(
                            title: lstReg02[index]['sernamevn'],
                            fontsize: 15,
                            color: Colors.brown),
                        trailing: SizedBox(
                          width: 80,
                          child: Row(
                            children: [
                              Visibility(
                                visible: lstReg02[index]['grptype'] == 2 &&
                                    lstReg02[index]['sersig'] == null,
                                child: Expanded(
                                  child: Row(
                                    children: [
                                      Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                Get.to(
                                                    () =>
                                                        resultServiceXetNghiem_ChuaXacNhan_View(),
                                                    arguments: lstReg02[index]);
                                              },
                                              child: Icon(
                                                FontAwesomeIcons.fileLines,
                                                color: Colors.blue,
                                              ),
                                            ),
                                            SizedBox(
                                                width: 35,
                                                child: textTemplate(
                                                    title: 'Kết quả',
                                                    fontsize: 10))
                                          ]),
                                      SizedBox(
                                        width: 10,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              InkWell(
                                  onTap: () async {
                                    messageBox.default_YesNoAlert(
                                        title: keyLang.a_53_Thong_Bao.tr,
                                        Content: textTemplate(
                                            title:
                                                'Bạn muốn xác nhận kết quả?'),
                                        YesClick: () async {
                                          Get.back();
                                          var res = await kbCtrl.SerSign_Report(
                                            regId: lstReg02[index]['regid'],
                                            regserId: lstReg02[index]
                                                ['regserid'],
                                            grptype: lstReg02[index]['grptype'],
                                            issign: lstReg02[index]['sersig'] ==
                                                null,
                                          );
                                          if (res.Succeeded) {
                                            messageBox.show_nackbar(
                                                message: 'Cập nhập thành công',
                                                iconwarning:
                                                    TypeIconWarning.info);
                                            await Get_listReg002();
                                          } else {
                                            if (res.Message == '101') {
                                              messageBox.show_nackbar(
                                                  message:
                                                      'Chưa có quyền xác nhận cho dịch vụ này');
                                            } else if (res.Message == '102') {
                                              messageBox.show_nackbar(
                                                  message:
                                                      'Chưa có kết quả cho dịch vụ này');
                                            }
                                          }
                                        },
                                        NoClick: () {
                                          Get.back();
                                        });
                                  },
                                  child: lstReg02[index]['sersig'] == null
                                      ? Icon(
                                          FontAwesomeIcons.signature,
                                          color: Color.fromARGB(
                                              255, 201, 151, 147),
                                        )
                                      : SizedBox(
                                          width: 60,
                                          child: textTemplate(
                                              title: lstReg02[index]['sersig']),
                                        )),
                            ],
                          ),
                        ),
                      );
                    })))
          ],
        ),
      ),
    );
  }

  Widget _buildTextNgayKham(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: Get.width * 0.75,
        child: Row(
          children: [
            Text(
              'Ngày khám',
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: CommonConsts.prkColor),
            ),
            SizedBox(
              width: 8,
            ),
            Expanded(
              child: Container(
                height: 40,
                decoration: CommonConsts.decirBorderTextField,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: TextFormField(
                      decoration: InputDecoration(
                        enabledBorder:
                            OutlineInputBorder(borderSide: BorderSide.none),
                        focusedBorder:
                            OutlineInputBorder(borderSide: BorderSide.none),
                      ),
                      controller: txtDate,
                      style: TextStyle(color: Colors.blue),
                      textAlign: TextAlign.center,
                      readOnly: true,
                      onTap: () {
                        showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(DateTime.now().year + 10))
                            .then((value) async {
                          if (value != null) {
                            txtDate.text = CommonFunts.toDateTime(value);
                            Get_listReg002();
                          }
                        });
                      }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
