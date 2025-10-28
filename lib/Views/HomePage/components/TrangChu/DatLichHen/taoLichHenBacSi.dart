import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/DatLichHen/datLichHenBacSiController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';

class taoLichHenBacSi extends StatelessWidget {
  const taoLichHenBacSi({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var datlichCtrler = Get.put(datLichHenBacSiController());
    PhongKhamController pkCltr = Get.put(PhongKhamController());
    CommonFunts funs = CommonFunts();
    return SafeArea(
      child: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: Scaffold(
          appBar: AppBar(
            title: Center(child: Text('Tao Lich Hen')),
            actions: [
              IconButton(
                  onPressed: () async {
                    var isValid = datlichCtrler.frmkey.currentState!.validate();
                    if (isValid) {
                      var result = await pkCltr.Insert_Sche002_Patient(
                          request: datlichCtrler.txtYeuCau.text,
                          symptom: datlichCtrler.txtTrieuChung.text,
                          apmT_DATE: datlichCtrler.txtNgayHen.text,
                          apmT_TIME: datlichCtrler.txtGioHen.text);
                      if (result.Succeeded) {
                        messageBox.show_nackbar(
                            message: Text(
                              keyLang.a_64_cap_nhat_thanh_cong.tr,
                            ),
                            iconwarning: TypeIconWarning.info);
                      }
                    }
                  },
                  icon: Icon(Icons.save))
            ],
          ),
          body: SingleChildScrollView(
            reverse: true,
            child: Form(
                key: datlichCtrler.frmkey,
                child: Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Column(children: [
                      _buildTitile('Trieu chung'),
                      TextFormField(
                        controller: datlichCtrler.txtTrieuChung,
                        validator: (value) {
                          if (value != '')
                            return null;
                          else {
                            FocusScope.of(context)
                                .requestFocus(datlichCtrler.nodeTrieuChung);
                            messageBox.show_nackbar(
                                message: Text('Triệu chứng không được rỗng'));
                            return "";
                          }
                        },
                        focusNode: datlichCtrler.nodeTrieuChung,
                        maxLines: 3,
                        decoration: CommonConsts.textDecor,
                      ),
                      _buildTitile('Yeu cau'),
                      TextFormField(
                          controller: datlichCtrler.txtYeuCau,
                          validator: (value) {
                            if (value != '')
                              return null;
                            else {
                              FocusScope.of(context)
                                  .requestFocus(datlichCtrler.nodeYeuCau);
                              messageBox.show_nackbar(
                                  message: Text('Yêu cầu không được rỗng'));
                              return "";
                            }
                          },
                          focusNode: datlichCtrler.nodeYeuCau,
                          maxLines: 3,
                          decoration: CommonConsts.textDecor),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            SizedBox(
                              width: Get.width * 0.55,
                              child: Row(children: [
                                Text('Ngay dat:'),
                                Expanded(
                                    child: TextFormField(
                                  focusNode: datlichCtrler.nodeNgay,
                                  controller: datlichCtrler.txtNgayHen,
                                  validator: (value) {
                                    var valid = funs.validDateFormat(value!);
                                    if (valid)
                                      return null;
                                    else {
                                      FocusScope.of(context)
                                          .requestFocus(datlichCtrler.nodeNgay);
                                      return "";
                                    }
                                  },
                                  decoration: InputDecoration(
                                    hintText: "dd/MM/yyyy",
                                    errorStyle: TextStyle(height: 0),
                                  ),
                                  textAlign: TextAlign.center,
                                  keyboardType: TextInputType.none,
                                  onTap: () {
                                    showDatePicker(
                                            context: context,
                                            initialDate: DateTime.now(),
                                            firstDate: DateTime(2000),
                                            lastDate: DateTime(
                                                DateTime.now().year + 10))
                                        .then((value) async {
                                      if (value != null) {
                                        String date = CommonFunts.toDateTime(
                                            value,
                                            formatDate: "dd/MM/yyyy");
                                        datlichCtrler.txtNgayHen.text = date;
                                      }
                                    });
                                  },
                                ))
                              ]),
                            ),
                            Expanded(
                                child: Row(
                              children: [
                                Text('Gio dat'),
                                Expanded(
                                    child: TextFormField(
                                  controller: datlichCtrler.txtGioHen,
                                  validator: (value) {
                                    var valid = funs.validTimeFormat(value!);
                                    if (valid)
                                      return null;
                                    else {
                                      FocusScope.of(context)
                                          .requestFocus(datlichCtrler.nodeGio);
                                      return "";
                                    }
                                  },
                                  focusNode: datlichCtrler.nodeGio,
                                  decoration:
                                      InputDecoration(hintText: "00:00"),
                                  textAlign: TextAlign.center,
                                  keyboardType: TextInputType.none,
                                  onTap: () {
                                    showTimePicker(
                                            context: context,
                                            initialTime: TimeOfDay(
                                                hour: datlichCtrler
                                                            .txtGioHen.text ==
                                                        ""
                                                    ? TimeOfDay.now().hour
                                                    : int.parse(datlichCtrler
                                                        .txtGioHen.text
                                                        .split(":")[0]),
                                                minute: datlichCtrler
                                                            .txtGioHen.text ==
                                                        ""
                                                    ? TimeOfDay.now().minute
                                                    : int.parse(datlichCtrler
                                                        .txtGioHen.text
                                                        .split(":")[1])))
                                        .then((value) {
                                      if (value != null) {
                                        String h = value.hour < 10
                                            ? "0${value.hour}"
                                            : "${value.hour}";
                                        String m = value.minute < 10
                                            ? "0${value.minute}"
                                            : "${value.minute}";
                                        String time = h + ":" + m;
                                        datlichCtrler.txtGioHen.text = time;
                                      }
                                    });
                                  },
                                ))
                              ],
                            ))
                          ],
                        ),
                      ),
                    ])
                  ],
                )),
          ),
        ),
      ),
    );
  }

  Padding _buildTitile(String titlte) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Text(titlte),
        ],
      ),
    );
  }
}
