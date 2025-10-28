import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class Edit_PhongKham_LichLamViec extends StatefulWidget {
  Edit_PhongKham_LichLamViec({Key? key}) : super(key: key);

  @override
  State<Edit_PhongKham_LichLamViec> createState() => _Edit_LichLamViecState();
}

class _Edit_LichLamViecState extends State<Edit_PhongKham_LichLamViec> {
  var pkCtrl = Get.put(PhongKhamController());

  @override
  Widget build(BuildContext context) {
    var lstData = <dynamic>[].obs;
    lstData.value = Get.arguments;
    Map<int, List<TextEditingController>> mapTextControler = Map();
    for (var item in lstData) {
      mapTextControler[item["id"]] = <TextEditingController>[
        TextEditingController(text: item["fTime"]),
        TextEditingController(text: item["tTime"])
      ];
    }
    final GlobalKey<FormState> frmKey = GlobalKey<FormState>();
    String day = "";
    if (lstData.length > 0) day = pkCtrl.converDay(lstData[0]["day"]);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sửa lịch làm việc',
          style: CommonConsts.TextStyle_Font01.copyWith(
              color: Colors.white, fontSize: 22),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildText_NgayLamViec(pkCtrl, day),
          Expanded(
            child: Form(
              key: frmKey,
              child: Obx(() => ListView.builder(
                    itemCount: lstData.length,
                    itemBuilder: (BuildContext context, int index) {
                      return ListTile(
                        title: Row(children: [
                          Text(keyLang.a_85_Tu_gio.tr,
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: Colors.blue)),
                          _builTimeControl(
                              mapTextControler, lstData, index, true),
                          Text(keyLang.a_86_Toi_gio.tr,
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: Colors.blue)),
                          _builTimeControl(
                              mapTextControler, lstData, index, false),
                          Expanded(
                            child: Container(
                              width: Get.width * 0.25,
                              child: Row(
                                children: [
                                  IconButton(
                                    onPressed: () async {
                                      TextEditingController txtFTime =
                                          mapTextControler[lstData[index]["id"]]
                                                  ?[0] ??
                                              TextEditingController();
                                      TextEditingController txtTTime =
                                          mapTextControler[lstData[index]["id"]]
                                                  ?[1] ??
                                              TextEditingController();
                                      var isValid =
                                          frmKey.currentState!.validate();
                                      if (isValid) {
                                        CommonConsts.showWaitData(
                                            'Cập nhật giờ');
                                        var res =
                                            await pkCtrl.Update_ScheClinicById(
                                                lstData[index]["id"],
                                                txtFTime.text,
                                                txtTTime.text);
                                        if (res.Succeeded) {
                                          CommonConsts.showdismiss();
                                          messageBox.show_nackbar(
                                              message: keyLang
                                                  .a_64_cap_nhat_thanh_cong.tr,
                                              iconwarning:
                                                  TypeIconWarning.info);
                                        } else
                                          CommonConsts.showdismiss();
                                      }
                                    },
                                    icon: Icon(
                                      FontAwesomeIcons.floppyDisk,
                                      color: Colors.blue,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      messageBox.default_YesNoAlert(
                                          title: keyLang.a_53_Thong_Bao.tr,
                                          Content: Text('Bạn muốn xóa?'),
                                          YesClick: () async {
                                            CommonConsts.showWaitData(
                                                'Đang xóa');
                                            var result = await pkCtrl
                                                .Delete_ScheClinicById(
                                                    lstData[index]["id"]);

                                            if (result.Succeeded) {
                                              lstData.remove(lstData[index]);
                                              CommonConsts.showdismiss();
                                              Get.back();
                                              messageBox.show_nackbar(
                                                  message: keyLang
                                                      .a_64_cap_nhat_thanh_cong
                                                      .tr,
                                                  iconwarning:
                                                      TypeIconWarning.info);
                                            }
                                          },
                                          NoClick: () {
                                            Get.back();
                                          });
                                    },
                                    icon: Icon(
                                      Icons.remove_circle_outline_outlined,
                                      color: Colors.red,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          )
                        ]),
                      );
                    },
                  )),
            ),
          )
        ],
      ),
    );
  }

  Row _buildText_NgayLamViec(PhongKhamController pkCtrl, String titile) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: CommonConsts.decorItemList(),
            padding: EdgeInsets.all(8.0),
            child: Text(
              titile,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.blue, fontSize: 22),
            ),
          ),
        ),
      ],
    );
  }

  Container _builTimeControl(
      Map<int, List<TextEditingController>> mapTextControler,
      List<dynamic> lstData,
      int index,
      bool isFTime) {
    // var t = mapTextControler[lstData[index]["id"]]?[(isFTime == true ? 0 : 1)];
    return Container(
      width: Get.width * 0.20,
      child: TextFormField(
        controller: mapTextControler[lstData[index]["id"]]
            ?[(isFTime == true ? 0 : 1)],
        maxLength: 5,
        readOnly: true,
        decoration: InputDecoration(
            hintText: "00:00",
            counter: Offstage(),
            hintStyle:
                TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
        validator: (value) {
          final reg = RegExp(r"^[0-9][0-9]:[0-9][0-9]$");
          print(reg.allMatches(value!).length);
          if (reg.allMatches(value).length == 0) {
            messageBox.show_nackbar(
                message: Text('$value không đúng định dạng giờ'));
            return "";
          }
          return null;
        },
        onTap: () {
          showTimePicker(
                  initialEntryMode: TimePickerEntryMode.dial,
                  context: context,
                  initialTime: TimeOfDay(
                      hour: (mapTextControler[lstData[index]["id"]]?[(isFTime == true ? 0 : 1)] as TextEditingController).text == ""
                          ? TimeOfDay.now().hour
                          : int.parse((mapTextControler[lstData[index]["id"]]
                                      ?[(isFTime == true ? 0 : 1)]
                                  as TextEditingController)
                              .text
                              .split(":")[0]),
                      minute:
                          (mapTextControler[lstData[index]["id"]]?[(isFTime == true ? 0 : 1)] as TextEditingController).text == ""
                              ? TimeOfDay.now().minute
                              : int.parse((mapTextControler[lstData[index]["id"]]
                                          ?[(isFTime == true ? 0 : 1)]
                                      as TextEditingController)
                                  .text
                                  .split(":")[1])))
              .then((value) {
            if (value != null) {
              String h = value.hour < 10 ? "0${value.hour}" : "${value.hour}";
              String m =
                  value.minute < 10 ? "0${value.minute}" : "${value.minute}";
              String time = h + ":" + m;
              (mapTextControler[lstData[index]["id"]]
                      ?[(isFTime == true ? 0 : 1)] as TextEditingController)
                  .text = time;
            }
          });
        },
        onChanged: (value) {
          onChangeTime(
              mapTextControler[lstData[index]["id"]]
                      ?[(isFTime == true ? 0 : 1)] ??
                  TextEditingController(),
              value);
        },
        //inputFormatters: [maskTimer],
        keyboardType: TextInputType.datetime,
        textAlign: TextAlign.center,
      ),
    );
  }

  void onChangeTime(TextEditingController txtTime, String value) {
    if (txtTime.text.length > 0 && txtTime.text.contains(':')) {
      List<String> lst = txtTime.text.split(":");
      if (lst[0] == "") {
        txtTime.text = "";
      }
    }
    if (txtTime.text.length == 1 && int.tryParse(value)! > 2) {
      txtTime.text = "0" + value + ":";
      txtTime.value = txtTime.value.copyWith(
          text: txtTime.text,
          selection: TextSelection.collapsed(offset: txtTime.text.length));
    } else if (value.length > 0 && value.length <= 2) {
      if ((int.tryParse(value) ?? -1) == 0)
        txtTime.text = "";
      // else if (value.length == 2 &&
      //     (int.tryParse(value) ?? -1) < 24 &&
      //     !oldTime.value.contains(":")) {
      //   txtTime.text = value + ":";
      //   txtTime.value = txtTime.value.copyWith(
      //       text: txtTime.text,
      //       selection: TextSelection.collapsed(offset: txtTime.text.length));
      // }
      else if (txtTime.text.length < 4 && (int.tryParse(value) ?? -1) > 23) {
        txtTime.text = "23:";
        txtTime.value = txtTime.value.copyWith(
            text: txtTime.text,
            selection: TextSelection.collapsed(offset: txtTime.text.length));
      }
    } else if (txtTime.text.length == 4) {
      List<String> lst = txtTime.text.split(':');
      if (lst[0].length == 2 && int.parse(lst[1]) >= 6) {
        txtTime.text = lst[0] + ":5";
        txtTime.value = txtTime.value.copyWith(
            text: txtTime.text,
            selection: TextSelection.collapsed(offset: txtTime.text.length));
      }
    } else if (txtTime.text.length == 5) {
      List<String> lst = txtTime.text.split(':');
      if (lst[0].length == 2 && int.parse(lst[0]) >= 24) {
        txtTime.text = "23:" + lst[1];
        txtTime.value = txtTime.value.copyWith(
            text: txtTime.text,
            selection: TextSelection.collapsed(offset: txtTime.text.length));
      }
    }
    // oldTime.value = txtTime.text;
  }
}
