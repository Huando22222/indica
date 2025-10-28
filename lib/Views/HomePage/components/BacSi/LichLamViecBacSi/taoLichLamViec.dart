import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class taoLichLamViec extends StatefulWidget {
  taoLichLamViec({Key? key}) : super(key: key);

  @override
  State<taoLichLamViec> createState() => _taoLichLamViecState();
}

class _taoLichLamViecState extends State<taoLichLamViec> {
  var checkAll = false.obs;

  var checkT2 = false.obs;

  var checkT3 = false.obs;

  var checkT4 = false.obs;

  var checkT5 = false.obs;

  var checkT6 = false.obs;

  var checkT7 = false.obs;

  var checkChuNhat = false.obs;

  TextEditingController txtTuGio = TextEditingController();

  var oldTuGio = "".obs;

  TextEditingController txtToiGio = TextEditingController();

  var oldToiGio = "".obs;

  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();

  var maskTimer = new MaskTextInputFormatter(
      mask: '##:##',
      filter: {"#": RegExp(r'[0-9]')},
      type: MaskAutoCompletionType.lazy);

  List<List<DateTime>> lstKhungGio = <List<DateTime>>[].obs;

  var pkCltr = Get.put(PhongKhamController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            keyLang.a_75_Tao_lich_lam_viec.tr,
            style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                color: Colors.white, fontSize: 22),
          ),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: CommonConsts.decorAppbar,
          ),
        ),
        body: Column(
          children: [
            Row(
              children: [
                _buildCheck(
                    keyLang.a_77_Tat_ca.tr,
                    checkAll,
                    checkAll,
                    checkT2,
                    checkT3,
                    checkT4,
                    checkT5,
                    checkT6,
                    checkT7,
                    checkChuNhat,
                    true),
                _buildCheck(
                    keyLang.a_78_Thu2.tr,
                    checkT2,
                    checkAll,
                    checkT2,
                    checkT3,
                    checkT4,
                    checkT5,
                    checkT6,
                    checkT7,
                    checkChuNhat,
                    false),
                _buildCheck(
                    keyLang.a_79_Thu3.tr,
                    checkT3,
                    checkAll,
                    checkT2,
                    checkT3,
                    checkT4,
                    checkT5,
                    checkT6,
                    checkT7,
                    checkChuNhat,
                    false),
                _buildCheck(
                    keyLang.a_80_Thu4.tr,
                    checkT4,
                    checkAll,
                    checkT2,
                    checkT3,
                    checkT4,
                    checkT5,
                    checkT6,
                    checkT7,
                    checkChuNhat,
                    false),
              ],
            ),
            Row(
              children: [
                _buildCheck(
                    keyLang.a_81_Thu5.tr,
                    checkT5,
                    checkAll,
                    checkT2,
                    checkT3,
                    checkT4,
                    checkT5,
                    checkT6,
                    checkT7,
                    checkChuNhat,
                    false),
                _buildCheck(
                    keyLang.a_82_Thu6.tr,
                    checkT6,
                    checkAll,
                    checkT2,
                    checkT3,
                    checkT4,
                    checkT5,
                    checkT6,
                    checkT7,
                    checkChuNhat,
                    false),
                _buildCheck(
                    keyLang.a_83_Thu7.tr,
                    checkT7,
                    checkAll,
                    checkT2,
                    checkT3,
                    checkT4,
                    checkT5,
                    checkT6,
                    checkT7,
                    checkChuNhat,
                    false),
                _buildCheck(
                    keyLang.a_84_ChuNhat.tr,
                    checkChuNhat,
                    checkAll,
                    checkT2,
                    checkT3,
                    checkT4,
                    checkT5,
                    checkT6,
                    checkT7,
                    checkChuNhat,
                    false),
              ],
            ),
            _buildThemGio(
                maskTimer,
                checkAll,
                checkT2,
                checkT3,
                checkT4,
                checkT5,
                checkT6,
                checkT7,
                checkChuNhat,
                lstKhungGio,
                txtTuGio,
                txtToiGio,
                context),
            _builLstKhungGio(lstKhungGio)
          ],
        ),
      ),
    ));
  }

  Obx _builLstKhungGio(List<List<DateTime>> lstKhungGio) {
    return Obx(() => Expanded(
        child: ListView.builder(
            itemCount: lstKhungGio.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Row(
                  children: [
                    Text(
                      'Khung giờ ' + (index + 1).toString() + ': ',
                      style: TextStyle(
                          color: Colors.blue, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      parseTextDate(
                          lstKhungGio[index][0], lstKhungGio[index][1]),
                      style: TextStyle(
                          color: Colors.green, fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                // trailing: IconButton(
                //     onPressed: () {
                //       lstKhungGio.removeAt(index);
                //     },
                //     icon: Icon(
                //       Icons.delete_outline,
                //       color: Colors.red,
                //     )),
              );
            })));
  }

  String parseTextDate(DateTime dt1, DateTime dt2) {
    return DateFormat('HH:mm').format(dt1).toString() +
        ' - ' +
        DateFormat('HH:mm').format(dt2).toString();
  }

  Padding _buildThemGio(
      MaskTextInputFormatter maskTimer,
      RxBool checkAll,
      RxBool checkT2,
      RxBool checkT3,
      RxBool checkT4,
      RxBool checkT5,
      RxBool checkT6,
      RxBool checkT7,
      RxBool checkChuNhat,
      List<List<DateTime>> lstItem,
      TextEditingController txtTuGio,
      TextEditingController txtToiGio,
      BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Form(
        key: frmKey,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
                child: Row(children: [
              Text(
                keyLang.a_85_Tu_gio.tr,
                style: TextStyle(
                    color: Colors.lightBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 15),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 3, right: 3),
                child: SizedBox(
                    width: 70, child: _buildTextField(txtTuGio, context)),
              ),
              Text(
                keyLang.a_86_Toi_gio.tr,
                style: TextStyle(
                    color: Colors.lightBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 15),
              ),
              SizedBox(width: 70, child: _buildTextField(txtToiGio, context)),
            ])),
            OutlinedButton(
              style: CommonConsts.buttonOutlineStyle,
              onPressed: () async {
                var isValid = frmKey.currentState!.validate();
                if (isValid) {
                  DateTime dtTuGio =
                      DateTime.parse("2022-02-13 " + txtTuGio.text + ":00");
                  DateTime dtToiGio =
                      DateTime.parse("2022-02-13 " + txtToiGio.text + ":00");
                  if (dtTuGio.hour > dtToiGio.hour) {
                    messageBox.show_nackbar(
                        message: 'Giờ bắt đầu không được lớn hơn giờ kết thúc');

                    return;
                  }
                  if ((dtTuGio.hour == dtToiGio.hour) &&
                      (dtTuGio.minute > dtToiGio.minute)) {
                    messageBox.show_nackbar(
                        message: 'Giờ bắt đầu không được lớn hơn giờ kết thúc');
                    return;
                  }
                  if (!checkT2.value &&
                      !checkT3.value &&
                      !checkT4.value &&
                      !checkT5.value &&
                      !checkT6.value &&
                      !checkT7.value &&
                      !checkChuNhat.value) {
                    messageBox.show_nackbar(
                        message: 'Chưa chọn thứ cần thêm giờ');

                    return;
                  }

                  CommonConsts.showWaitData('Cập nhật dữ liêu');
                  if (checkT2.value)
                    await pkCltr.Update_ScheDoctor("keyServer", "empId",
                        txtTuGio.text, txtToiGio.text, "T2");
                  if (checkT3.value)
                    await pkCltr.Update_ScheDoctor("keyServer", "empId",
                        txtTuGio.text, txtToiGio.text, "T3");
                  if (checkT4.value)
                    await pkCltr.Update_ScheDoctor("keyServer", "empId",
                        txtTuGio.text, txtToiGio.text, "T4");
                  if (checkT5.value)
                    await pkCltr.Update_ScheDoctor("keyServer", "empId",
                        txtTuGio.text, txtToiGio.text, "T5");
                  if (checkT6.value)
                    await pkCltr.Update_ScheDoctor("keyServer", "empId",
                        txtTuGio.text, txtToiGio.text, "T6");
                  if (checkT7.value)
                    await pkCltr.Update_ScheDoctor("keyServer", "empId",
                        txtTuGio.text, txtToiGio.text, "T7");
                  if (checkChuNhat.value)
                    await pkCltr.Update_ScheDoctor("keyServer", "empId",
                        txtTuGio.text, txtToiGio.text, "CN");
                  CommonConsts.showdismiss();
                  lstItem.add([dtTuGio, dtToiGio]);
                  messageBox.show_nackbar(
                      message: keyLang.a_64_cap_nhat_thanh_cong.tr,
                      iconwarning: TypeIconWarning.info);
                }
              },
              child: Text(
                keyLang.a_76_Them_khung_gio.tr,
                style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                    color: CommonConsts.prkColor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextFormField _buildTextField(
      TextEditingController txtToiGio, BuildContext context) {
    return TextFormField(
      controller: txtToiGio,
      readOnly: true,
      decoration: InputDecoration(
          hintText: "00:00",
          hintStyle:
              TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
      style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
      validator: (value) {
        if (value == '')
          return "Từ giờ không được rỗng";
        else if (value!.length != 5) return "Không đúng định dạng";
        return null;
      },
      onChanged: (value) {
        onChangeTime(txtToiGio, value, oldToiGio);
      },
      onTap: () {
        showTimePicker(
                context: context,
                initialTime: TimeOfDay(
                    hour: txtToiGio.text == ""
                        ? TimeOfDay.now().hour
                        : int.parse(txtToiGio.text.split(":")[0]),
                    minute: txtToiGio.text == ""
                        ? TimeOfDay.now().minute
                        : int.parse(txtToiGio.text.split(":")[1])))
            .then((value) {
          if (value != null) {
            String h = value.hour < 10 ? "0${value.hour}" : "${value.hour}";
            String m =
                value.minute < 10 ? "0${value.minute}" : "${value.minute}";
            String time = h + ":" + m;
            txtToiGio.text = time;
          }
        });
      },
      //inputFormatters: [maskTimer],
      keyboardType: TextInputType.none,
      textAlign: TextAlign.center,
    );
  }

  void onChangeTime(
      TextEditingController txtTime, String value, RxString oldTime) {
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
      else if (value.length == 2 &&
          (int.tryParse(value) ?? -1) < 24 &&
          !oldTime.value.contains(":")) {
        txtTime.text = value + ":";
        txtTime.value = txtTime.value.copyWith(
            text: txtTime.text,
            selection: TextSelection.collapsed(offset: txtTime.text.length));
      } else if (txtTime.text.length < 4 && (int.tryParse(value) ?? -1) > 23) {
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
    oldTime.value = txtTime.text;
  }

  Obx _buildCheck(
      String tilte,
      RxBool check,
      RxBool checkAll,
      RxBool checkT2,
      RxBool checkT3,
      RxBool checkT4,
      RxBool checkT5,
      RxBool checkT6,
      RxBool checkT7,
      RxBool checkChuNhat,
      bool all) {
    return Obx(() => Row(
          children: [
            Checkbox(
                fillColor: MaterialStateProperty.all(Colors.green),
                //activeColor: Colors.blue,
                value: check.value,
                onChanged: (val) {
                  check.value = val!;
                  if (all) {
                    checkT2.value = checkT3.value = checkT4.value =
                        checkT5.value = checkT6.value =
                            checkT7.value = checkChuNhat.value = val;
                  } else {
                    if (!val)
                      checkAll.value = false;
                    else {
                      if (checkT2.value &&
                          checkT3.value &&
                          checkT4.value &&
                          checkT5.value &&
                          checkT6.value &&
                          checkT7.value &&
                          checkChuNhat.value) checkAll.value = true;
                    }
                  }
                }),
            Text(
              tilte,
              style: TextStyle(
                  color: Colors.lightBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 15),
            )
          ],
        ));
  }
}
