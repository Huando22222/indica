import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/DatLich/findPatient.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class mep002 {
  String itemid = "";
  String namevn = "";
  double qtymin = 0;
  String dosage = "";
  String guide = "";
  String unitid = "";
}

class itemKeDon {
  TextEditingController txtSang = TextEditingController();
  TextEditingController txtTrua = TextEditingController();
  TextEditingController txtChieu = TextEditingController();
  TextEditingController txtToi = TextEditingController();
  TextEditingController txtChiDan = TextEditingController();
  FocusNode txtChiDanFocusNode = FocusNode();
  dynamic medic;
  final totalqty = '0'.obs;
  itemKeDon(
      {required this.medic,
      String? Sang,
      String? Trua,
      String? Chieu,
      String? Toi,
      String? LieuDung}) {
    txtSang.text = Sang ?? '';
    txtTrua.text = Trua ?? '';
    txtChieu.text = Chieu ?? '';
    txtToi.text = Toi ?? '';
    txtChiDan.text = LieuDung ?? medic['guide'];
  }
  double convertQty(String qty) {
    try {
      if (qty == '') return 0;
      if (CommonFunts.isNumeric(qty)) {
        return double.parse(qty);
      } else {
        if (qty.contains('/')) {
          List<String> lstStr = qty.split('/');
          if (lstStr.length == 2) {
            if (double.parse(lstStr[1]) > 0) {
              return double.parse(lstStr[0]) / double.parse(lstStr[1]);
            }
          }
        }
      }
      return 0;
    } catch (e) {
      return double.parse("0");
    }
  }

  String totalQty(String dayUse) {
    double total = convertQty(txtSang.text.toString()) +
        convertQty(txtTrua.text.toString()) +
        convertQty(txtChieu.text.toString()) +
        convertQty(txtToi.text.toString());
    total = total * (CommonFunts.toDouble(dayUse));
    totalqty.value = NumberFormat.decimalPattern().format(total);
    return NumberFormat.decimalPattern().format(total);
  }
}

class keDonThuoc_phongMach extends StatelessWidget {
  keDonThuoc_phongMach({Key? key}) : super(key: key);
  final lstMedic = <itemKeDon>[].obs;
  final lstFindeMedic = <itemKeDon>[].obs;
  final reverseScroll = false.obs;
  final lstPtnInDay = [].obs;
  final findPatient _clsfindPatient = findPatient();
  final txtTenKh = TextEditingController();
  var curPatient;
  final focusNodeKH = FocusNode();
  final TextEditingController txtNameFind = TextEditingController();
  final TextEditingController txtTrieuChung = TextEditingController();
  final TextEditingController txtChanDoan = TextEditingController();
  final TextEditingController txtLoiDan = TextEditingController();
  final TextEditingController txtSoNgayTaiKham = TextEditingController();
  final TextEditingController txtNgayTaiKham = TextEditingController();
  final selectIndexFind = 0.obs;
  final selectIndexMed = 0.obs;
  // funtion
  double convertQty(String qty) {
    try {
      if (qty == '') return 0;
      if (CommonFunts.isNumeric(qty)) {
        return double.parse(qty);
      } else {
        if (qty.contains('/')) {
          List<String> lstStr = qty.split('/');
          if (lstStr.length == 2) {
            if (double.parse(lstStr[1]) > 0) {
              return double.parse(lstStr[0]) / double.parse(lstStr[1]);
            }
          }
        }
      }
      return 0;
    } catch (e) {
      return double.parse("0");
    }
  }

  String getDosage(itemKeDon item) {
    String res = '';
    if (convertQty(item.txtSang.text) > 0) {
      res = 'Sáng ' + item.txtSang.text;
    }
    if (convertQty(item.txtTrua.text) > 0) {
      res += (res == '' ? 'Trưa ' : ', trưa ') + item.txtTrua.text;
    }
    if (convertQty(item.txtChieu.text) > 0) {
      res += (res == '' ? 'Chiều ' : ', chiều ') + item.txtChieu.text;
    }
    if (convertQty(item.txtToi.text) > 0) {
      res += (res == '' ? 'Tối ' : ', tối ') + item.txtToi.text;
    }
    return res;
  }

  commit_DonThuoc() async {
    FocusManager.instance.primaryFocus?.unfocus();
    CommonConsts.showWaitData(keyLang.a_71_Cap_nhat_du_lieu.tr);
    khamBenhController kbCltr = Get.find();
    List<Map> lstThuoc = [];
    for (var item in lstMedic) {
      Map mp02 = Map();
      mp02['itemid'] = item.medic['itemid'];
      mp02['namevn'] = item.medic['namevn'];
      mp02['qtymin'] = convertQty(item.txtSang.text) +
          convertQty(item.txtTrua.text) +
          convertQty(item.txtChieu.text) +
          convertQty(item.txtToi.text);
      mp02['dosage'] = getDosage(item);
      mp02['guide'] = item.txtChiDan.text;
      mp02['unitid'] = item.medic['unitid'];
      mp02['dayuse'] = txtSoNgayTaiKham.text;
      lstThuoc.add(mp02);
    }
    var res = await kbCltr.Commit_DonThuoc_PhongMach(
        mepid: '',
        regid: curPatient['regid'],
        ptnid: curPatient['ptnid'],
        ptnname: curPatient['ptnname'],
        mepreex: txtNgayTaiKham.text != ''
            ? CommonFunts.convertDateString(txtNgayTaiKham.text)
            : '',
        mepdiag: txtChanDoan.text,
        mepnote: txtLoiDan.text,
        isSign: true,
        dayuse: CommonFunts.toInt(txtSoNgayTaiKham.text),
        lstthuoc: lstThuoc);
    if (res.Succeeded) {
      CommonConsts.showdismiss();
      Get.back();
      messageBox.show_nackbar(
          message: keyLang.a_64_cap_nhat_thanh_cong.tr,
          iconwarning: TypeIconWarning.info);
      return;
    } else {
      messageBox.show_nackbar(message: 'Cập nhật thất bại');
    }
    CommonConsts.showdismiss();
  }

  Get_ListPTNInDay_PhongMach() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);

    Patient_Controler ptCtrl = Get.find();
    var res = await ptCtrl.Get_ListPTNInDay_PhongMach();
    if (res.Succeeded) {
      CommonConsts.showdismiss();
      lstPtnInDay.value = CommonFunts.TolowerAllkeys(res.Data as List);
      if (lstPtnInDay.length > 0) {
        curPatient = lstPtnInDay[0];
        txtTenKh.text = curPatient['ptnname'];
      }
    }
    CommonConsts.showdismiss();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  get_Med002() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    lstFindeMedic.value = [];
    selectIndexFind.value = 0;
    khamBenhController kbCltr = Get.find();
    var res = await kbCltr.Get_ListMED002(mednamevn: txtNameFind.text);
    if (res.Succeeded) {
      CommonConsts.showdismiss();
      var listRes = CommonFunts.TolowerAllkeys(res.Data as List);
      if (listRes.length == 0) {
        messageBox.show_nackbar(
            message: 'Không có thuốc cần tìm',
            iconwarning: TypeIconWarning.info);
      }
      for (var item in listRes) {
        lstFindeMedic.add(new itemKeDon(medic: item));
      }
    }
    CommonConsts.showdismiss();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    Get_ListPTNInDay_PhongMach();
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        selectIndexMed.value = -1;
      },
      child: SafeArea(
        child: Scaffold(
          body: Column(
            children: [appbar(), Expanded(child: body(context))],
          ),
        ),
      ),
    );
  }

  Widget body(BuildContext context) => Column(
        children: [
          Expanded(
              child: SingleChildScrollView(
            reverse: reverseScroll.value,
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: textLable_typ01(
                        lable_: 'Họ và tên khách hàng',
                        witdth: Get.width * 0.7,
                        multiline: false,
                        height: 35,
                        controller: txtTenKh,
                        focusNode: focusNodeKH,
                        readOnly: true,
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          IconButton(
                              onPressed: () async {
                                Get_ListPTNInDay_PhongMach();
                              },
                              icon: Icon(
                                Icons.refresh,
                                color: CommonConsts.prkColor,
                              )),
                          IconButton(
                              onPressed: () async {
                                _clsfindPatient.ptnChoose = {};
                                Get_ListPTNInDay_PhongMach();
                                _clsfindPatient.listPtn.value = lstPtnInDay;

                                await _clsfindPatient.showFindPatient(context);
                                if (_clsfindPatient.ptnChoose.length > 0) {
                                  txtTenKh.text =
                                      _clsfindPatient.ptnChoose['ptnname'];
                                  curPatient = _clsfindPatient.ptnChoose;
                                }
                              },
                              icon: Icon(
                                FontAwesomeIcons.searchengin,
                                color: CommonConsts.prkColor,
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: _buildChanDoan(context)),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                    height: Get.height * 0.5,
                    child: Obx(() => Scrollbar(
                          child: ListView.builder(
                              itemCount: lstMedic.length,
                              itemBuilder: (context, index) {
                                return _buildItemThuoc(lstMedic[index], index);
                              }),
                        ))),
              ],
            ),
          )),
          Container(
            color: Colors.blue.shade100,
            height: 50,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100,
                  child: OutlinedButton(
                      style: CommonConsts.buttonOutlineStyle.copyWith(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green),
                          side: MaterialStateProperty.all(
                              BorderSide(width: 1.5, color: Colors.green))),
                      onPressed: () {
                        if (txtChanDoan.text == '') {
                          messageBox.show_nackbar(
                              message: 'Chẩn đoán không được rỗng');

                          return;
                        }
                        if (lstMedic.length <= 0) {
                          messageBox.show_nackbar(
                              message: 'Chưa có tiết đơn thuốc');

                          return;
                        } else {
                          var lstLieuDung = lstMedic.where((p0) =>
                              (p0.txtSang.text == '' &&
                                  p0.txtTrua.text == '' &&
                                  p0.txtChieu.text == '' &&
                                  p0.txtToi.text == ''));
                          if (lstLieuDung.length > 0) {
                            messageBox.show_nackbar(
                                message: 'Chưa nhập liều dùng cho: ' +
                                    lstLieuDung.first.medic['namevn']);

                            try {
                              selectIndexMed.value =
                                  lstMedic.indexOf(lstLieuDung.first);
                            } catch (e) {}

                            return;
                          }
                          var lstChiDan =
                              lstMedic.where((p0) => (p0.txtChiDan.text == ''));
                          if (lstChiDan.length > 0) {
                            messageBox.show_nackbar(
                                message: 'Chưa nhập chỉ dẫn cho: ' +
                                    lstChiDan.first.medic['namevn']);

                            try {
                              FocusScope.of(context).requestFocus(
                                  lstChiDan.first.txtChiDanFocusNode);
                              selectIndexMed.value =
                                  lstMedic.indexOf(lstChiDan.first);
                            } catch (e) {}

                            return;
                          }
                          commit_DonThuoc();
                        }
                      },
                      child: textTemplate(title: 'Lưu', color: Colors.white)),
                ),
                SizedBox(
                  width: 20,
                ),
                SizedBox(
                  width: 100,
                  child: OutlinedButton(
                      style: CommonConsts.buttonOutlineStyle.copyWith(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green),
                          side: MaterialStateProperty.all(
                              BorderSide(width: 1.5, color: Colors.green))),
                      onPressed: () {
                        Get.back();
                      },
                      child:
                          textTemplate(title: 'Bỏ qua', color: Colors.white)),
                )
              ],
            ),
          )
        ],
      );

  Container appbar() {
    return Container(
      width: Get.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text(
              'Đơn thuốc',
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: Colors.white, fontSize: 22),
            ),
          ),
        ],
      ),
      height: 50,
      decoration: CommonConsts.decorAppbar,
    );
  }

  Widget _buildChanDoan(BuildContext context) {
    return Column(
      children: [
        // _buildTextField(lable: 'Triệu chứng', txtController: txtTrieuChung),
        // textField_autosize(
        //     lable: 'Triệu chứng',
        //     txtController: txtTrieuChung,
        //     width: Get.width * 0.95),
        textField_autosize(
            lable: 'Chẩn đoán',
            txtController: txtChanDoan,
            width: Get.width * 0.95),
        textField_autosize(
            lable: 'Lời dặn',
            txtController: txtLoiDan,
            width: Get.width * 0.95),
        // _buildTextField(lable: 'Chẩn đoán', txtController: txtChanDoan),
        // _buildTextField(lable: 'Lời dặn', txtController: txtLoiDan),
        _buildNgayTaiKham(context)
      ],
    );
  }

  Widget buildKeToa(BuildContext context) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            // OutlinedButton(
            //     style: CommonConsts.buttonOutlineStyle,
            //     onPressed: () async {
            //       await showFindMedic(context);
            //     },
            //     child: textTemplate(
            //         title: 'Thêm thuốc', color: CommonConsts.prkColor)),
            // Spacer(),
            // OutlinedButton(
            //     style: CommonConsts.buttonOutlineStyle,
            //     onPressed: () async {
            //       if (txtTrieuChung.text == '') {
            //         messageBox.show_nackbar(
            //             message: 'Triệu chứng không được rỗng');

            //         return;
            //       }
            //       if (txtChanDoan.text == '') {
            //         messageBox.show_nackbar(
            //             message: 'Chẩn đoán không được rỗng');

            //         return;
            //       }
            //       if (lstMedic.length <= 0) {
            //         messageBox.show_nackbar(message: 'Chưa có tiết đơn thuốc');

            //         return;
            //       } else {
            //         var lstLieuDung = lstMedic.where((p0) =>
            //             (p0.txtSang.text == '' &&
            //                 p0.txtTrua.text == '' &&
            //                 p0.txtChieu.text == '' &&
            //                 p0.txtToi.text == ''));
            //         if (lstLieuDung.length > 0) {
            //           messageBox.show_nackbar(
            //               message: 'Chưa nhập liều dùng cho: ' +
            //                   lstLieuDung.first.medic['namevn']);

            //           try {
            //             selectIndexMed.value =
            //                 lstMedic.indexOf(lstLieuDung.first);
            //           } catch (e) {}

            //           return;
            //         }
            //         var lstChiDan =
            //             lstMedic.where((p0) => (p0.txtChiDan.text == ''));
            //         if (lstChiDan.length > 0) {
            //           messageBox.show_nackbar(
            //               message: 'Chưa nhập chỉ dẫn cho: ' +
            //                   lstChiDan.first.medic['namevn']);

            //           try {
            //             FocusScope.of(context)
            //                 .requestFocus(lstChiDan.first.txtChiDanFocusNode);
            //             selectIndexMed.value =
            //                 lstMedic.indexOf(lstChiDan.first);
            //           } catch (e) {}

            //           return;
            //         }
            //         commit_DonThuoc();
            //       }
            //     },
            //     child: textTemplate(
            //         title: 'Lưu đơn thuốc', color: CommonConsts.prkColor)),
          ],
        ),
        Expanded(
          child: Obx(() => Scrollbar(
                child: ListView.builder(
                    itemCount: lstMedic.length,
                    itemBuilder: (context, index) {
                      return _buildItemThuoc(lstMedic[index], index);
                    }),
              )),
        )
      ],
    );
  }

  _buildItemThuoc(dynamic data, int index) {
    var it = data as itemKeDon;
    data.totalQty(txtSoNgayTaiKham.text);
    return InkWell(
      onTap: () {
        selectIndexMed.value = index;
      },
      child: Obx(() => Container(
            decoration: selectIndexMed.value == index
                ? CommonConsts.decorItemList()
                : null,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                          width: Get.width * 0.66,
                          child: textTemplate(
                              title: (data as itemKeDon).medic['namevn'],
                              color: selectIndexMed.value == index
                                  ? Colors.green
                                  : CommonConsts.prkColor)),
                      Obx(() => textTemplate(
                          title: data.totalqty.value +
                              ' ' +
                              data.medic['unitname'],
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: selectIndexMed.value == index
                                  ? Colors.green
                                  : CommonConsts.prkColor,
                              fontStyle: FontStyle.italic))),
                      IconButton(
                          onPressed: () {
                            messageBox.default_YesNoAlert(
                                title: keyLang.a_53_Thong_Bao.tr,
                                titleStyle:
                                    CommonConsts.TextStyle_Font01.copyWith(
                                        color: CommonConsts.prkColor),
                                Content: textTemplate(
                                    title: 'Bạn muốn hủy thuốc này?'),
                                YesClick: () {
                                  lstMedic.remove(data);
                                  Get.back();
                                },
                                NoClick: () {
                                  Get.back();
                                });
                          },
                          icon: Icon(
                            FontAwesomeIcons.circleMinus,
                            color: Colors.red,
                            size: 25,
                          ))
                    ],
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildTextLieuDung(
                            width: 85,
                            data: data,
                            title: 'Sáng',
                            controller: data.txtSang,
                            index: index),
                        _buildTextLieuDung(
                            width: 85,
                            data: data,
                            title: 'Trưa',
                            controller: data.txtTrua,
                            index: index),
                        _buildTextLieuDung(
                            width: 90,
                            data: data,
                            title: 'Chiều',
                            controller: data.txtChieu,
                            index: index),
                        _buildTextLieuDung(
                            width: 85,
                            data: data,
                            title: 'Tối',
                            controller: data.txtToi,
                            index: index),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),
                  Container(
                    decoration: selectIndexMed.value == index
                        ? BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.green))
                        : null,
                    child: SizedBox(
                        width: Get.width,
                        height: selectIndexMed.value == index ? 40 : 0,
                        child: TextField(
                          controller: data.txtChiDan,
                          focusNode: data.txtChiDanFocusNode,
                          onTap: () => selectIndexMed.value = index,
                          textAlign: TextAlign.start,
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: selectIndexMed.value == index
                                  ? Colors.green
                                  : CommonConsts.prkColor,
                              fontSize: 15,
                              fontStyle: FontStyle.italic),
                          decoration: InputDecoration(
                              hintText: 'Chưa nhập chỉ dẫn dùng thuốc...',
                              border: OutlineInputBorder(
                                  //Outline border type for TextFeild
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide.none)),
                        )),
                  ),
                ],
              ),
            ),
          )),
    );
  }

  _buildNgayTaiKham(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Stack(children: [
        Row(
          children: [
            textTemplate(title: 'Ngày tái khám'),
            SizedBox(
              width: 5,
            ),
            Container(
              width: 60,
              height: 30,
              decoration: BoxDecoration(
                border: Border.all(
                    width: 1.0, color: Color.fromARGB(255, 42, 145, 230)),
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                    bottomLeft: Radius.circular(5),
                    bottomRight: Radius.circular(5)),
              ),
              child: SizedBox(
                width: 60,
                height: 25,
                child: TextField(
                  onChanged: (value) {
                    if (CommonFunts.isNumeric(value)) {
                      DateTime dtCur = DateTime.now();
                      dtCur =
                          dtCur.add(Duration(days: CommonFunts.toInt(value)));
                      txtNgayTaiKham.text = CommonFunts.toDateTime(dtCur);
                    } else {
                      txtNgayTaiKham.text = '';
                    }
                    for (var it in lstMedic) {
                      it.totalQty(txtSoNgayTaiKham.text);
                    }
                  },
                  controller: txtSoNgayTaiKham,
                  maxLength: 3,
                  style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                      color: CommonConsts.prkColor),
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    counterText: '',
                    enabledBorder:
                        OutlineInputBorder(borderSide: BorderSide.none),
                    focusedBorder:
                        OutlineInputBorder(borderSide: BorderSide.none),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: Container(
                height: 30,
                decoration: BoxDecoration(
                  border: Border.all(
                      width: 1.0, color: Color.fromARGB(255, 42, 145, 230)),
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(5),
                      topRight: Radius.circular(5),
                      bottomLeft: Radius.circular(5),
                      bottomRight: Radius.circular(5)),
                ),
                child: SizedBox(
                  height: 25,
                  child: TextField(
                    onTap: () {
                      showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime(DateTime.now().year + 10))
                          .then((value) async {
                        if (value != null) {
                          // String date = CommonFunts.toDateTime(value,
                          //     formatDate: "yyyy-MM-dd");
                          final difference =
                              value.difference(DateTime.now()).inDays + 1;
                          txtSoNgayTaiKham.text = difference.toString();
                          txtNgayTaiKham.text = CommonFunts.toDateTime(value);
                          for (var it in lstMedic) {
                            it.totalQty(txtSoNgayTaiKham.text);
                          }
                        }
                      });
                    },
                    readOnly: true,
                    controller: txtNgayTaiKham,
                    maxLength: 3,
                    style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                        color: CommonConsts.prkColor),
                    keyboardType: TextInputType.none,
                    textAlign: TextAlign.left,
                    decoration: InputDecoration(
                      counterText: '',
                      enabledBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Container(
              width: 60,
              child: OutlinedButton(
                  style: CommonConsts.buttonOutlineStyle.copyWith(
                      backgroundColor: MaterialStateProperty.all(Colors.white)),
                  onPressed: () async {
                    await showFindMedic(context);
                  },
                  child: Icon(
                    FontAwesomeIcons.pills,
                    color: Colors.blue,
                  )),
            ),
          ],
        ),
      ]),
    );
  }

  Future showFindMedic(BuildContext context) => showDialog(
      context: context,
      builder: (context) => AlertDialog(
            insetPadding: const EdgeInsets.all(5),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.0))),
            contentPadding: EdgeInsets.zero,
            content: SingleChildScrollView(
              child: Container(
                color: Color.fromARGB(255, 125, 232, 168).withOpacity(0.2),
                width: Get.width,
                height: Get.height * 0.8,
                child: Column(
                  children: [
                    SizedBox(
                      height: 40,
                      child: Center(
                          child: textTemplate(
                              title: 'Danh mục thuốc',
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  color: CommonConsts.prkColor, fontSize: 20))),
                    ),
                    Divider(
                      thickness: 3,
                      color: Colors.green,
                    ),
                    Container(
                      color: Colors.white,
                      child: Column(
                        children: [
                          _buildFindMed(
                              title: 'Nhập tên thuốc cần tìm',
                              controller: txtNameFind),
                          Container(
                            // color: Colors.amber,
                            height: Get.height * 0.58,
                            child: Obx(() => ListView.builder(
                                  itemCount: lstFindeMedic.length,
                                  itemBuilder: (context, index) {
                                    return _buildItemFindThuoc(index, context);
                                  },
                                )),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        color: Colors.white,
                        height: 30,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                                onPressed: () {
                                  Get.back();
                                },
                                child: Text('Hoàn thành'))
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ));
  _buildTextLieuDung(
      {required String title,
      double? width = 90,
      required itemKeDon data,
      required TextEditingController controller,
      required int index}) {
    return Container(
      width: width ?? 90,
      child: Row(
        children: [
          textTemplate(
              title: title,
              style: TextStyle(
                  color: selectIndexMed.value == index
                      ? Colors.green
                      : CommonConsts.prkColor)),
          SizedBox(
            width: 3,
          ),
          Column(
            children: [
              Obx(() => Visibility(
                    visible: selectIndexMed.value == index,
                    child: Container(
                      height: 35,
                      child: IconButton(
                          padding: const EdgeInsets.all(0),
                          onPressed: () {
                            if (CommonFunts.isNumeric(controller.text) ||
                                controller.text == '') {
                              int num = int.tryParse(controller.text) ?? 0;
                              controller.text = (num + 1).toString();
                              data.totalQty(txtSoNgayTaiKham.text);
                            }
                          },
                          icon: Icon(FontAwesomeIcons.circleChevronUp,
                              size: 23, color: Colors.green)),
                    ),
                  )),
              SizedBox(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue)),
                    child: SizedBox(
                        width: 48,
                        height: 25,
                        child: TextField(
                          controller: controller,
                          onTap: () => selectIndexMed.value = index,
                          textAlign: TextAlign.center,
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: CommonConsts.prkColor),
                          decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  //Outline border type for TextFeild
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  borderSide: BorderSide.none)),
                        )),
                  ),
                ),
              ),
              Obx(() => Visibility(
                    visible: selectIndexMed.value == index,
                    child: Container(
                      height: 35,
                      child: IconButton(
                          padding: const EdgeInsets.all(0),
                          onPressed: () {
                            if (CommonFunts.isNumeric(controller.text)) {
                              int num = int.tryParse(controller.text) ?? 0;
                              if (num > 0) {
                                controller.text = (num - 1).toString();
                                data.totalQty(txtSoNgayTaiKham.text);
                              }
                            }
                          },
                          icon: Icon(FontAwesomeIcons.circleChevronDown,
                              size: 23, color: Colors.green)),
                    ),
                  )),
            ],
          ),
        ],
      ),
    );
  }

  _buildTextLieuDung_find(
      {required String title,
      double? width,
      Color? color,
      required TextEditingController controller}) {
    double width_ = (width ?? 80) - (title == 'Tối' ? 25 : 45);
    return Stack(
      children: [
        Container(
          width: width ?? 85,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: title == 'Tối' ? 25 : 45,
                child: textTemplate(
                    title: title,
                    style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                        color: color, fontSize: 14)),
              ),
              Container(
                child: SizedBox(
                  width: width_,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: width_,
                        height: 30,
                        child: IconButton(
                            padding: const EdgeInsets.all(0),
                            onPressed: () {
                              if (CommonFunts.isNumeric(controller.text) ||
                                  controller.text == '') {
                                int num = int.tryParse(controller.text) ?? 0;
                                controller.text = (num + 1).toString();
                              }
                            },
                            icon: Icon(FontAwesomeIcons.circleChevronUp,
                                size: 23, color: Colors.green)),
                      ),
                      SizedBox(
                        height: 25,
                        width: width_,
                      ),
                      Container(
                        width: width_,
                        height: 30,
                        child: IconButton(
                            padding: const EdgeInsets.all(0),
                            onPressed: () {
                              if (CommonFunts.isNumeric(controller.text)) {
                                int num = int.tryParse(controller.text) ?? 0;
                                if (num > 0) {
                                  controller.text = (num - 1).toString();
                                }
                              }
                            },
                            icon: Icon(FontAwesomeIcons.circleChevronDown,
                                size: 23, color: Colors.green)),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        Positioned(
          left: title == 'Tối' ? 25 : 45,
          top: 30,
          child: SizedBox(
            height: 25,
            width: width_,
            child: TextField(
              controller: controller,
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: CommonConsts.prkColor, fontSize: 11),
              maxLength: 5,
              decoration: InputDecoration(
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide(color: Colors.blue),
                  )),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFindMed(
      {required String title, required TextEditingController controller}) {
    return SizedBox(
      height: 40,
      width: Get.width * 0.9,
      child: TextField(
        controller: controller,
        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
            color: CommonConsts.prkColor, fontSize: 15),
        decoration: InputDecoration(
          counterText: '',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
            borderSide: BorderSide(color: Colors.blue),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
            borderSide: BorderSide(color: Colors.blue),
          ),
          suffix: IconButton(
            onPressed: () async {
              if (txtNameFind.text == '') {
                messageBox.show_nackbar(message: 'Chưa nhập tên thuốc cần tìm');
                return;
              }
              get_Med002();
            },
            icon: Icon(
              FontAwesomeIcons.searchengin,
              color: Colors.blue,
            ),
          ),
        ),
        textAlign: TextAlign.start,
      ),
    );
  }

  Widget _buildItemFindThuoc(int index, BuildContext context) {
    return Obx(() => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Container(
            width: Get.width,
            decoration: selectIndexFind.value == index
                ? CommonConsts.decorItemList()
                : null,
            child: ListTile(
              onTap: () {
                selectIndexFind.value = index;
              },
              selected: selectIndexFind.value == index,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: Get.width * 0.7,
                        child: textTemplate(
                            title: lstFindeMedic[index].medic["namevn"],
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: selectIndexFind.value == index
                                        ? Colors.green
                                        : (lstMedic
                                                    .where((p0) =>
                                                        p0.medic['itemid']
                                                            .toString()
                                                            .toLowerCase() ==
                                                        lstFindeMedic[index]
                                                            .medic['itemid']
                                                            .toString()
                                                            .toLowerCase())
                                                    .length >
                                                0
                                            ? Colors.lightBlue
                                            : CommonConsts.prkColor),
                                    fontSize: 15)),
                      ),
                      Spacer(),
                      Visibility(
                        visible: selectIndexFind.value == index,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            IconButton(
                              onPressed: () {
                                if (lstMedic
                                        .where((p0) =>
                                            p0.medic['itemid']
                                                .toString()
                                                .toLowerCase() ==
                                            lstFindeMedic[index]
                                                .medic['itemid']
                                                .toString()
                                                .toLowerCase())
                                        .length <=
                                    0) {
                                  /* #region set focus find thuoc*/
                                  var lstLieuDung =
                                      lstFindeMedic[selectIndexFind.value];
                                  if ((lstLieuDung.txtSang.text == '' &&
                                      lstLieuDung.txtTrua.text == '' &&
                                      lstLieuDung.txtChieu.text == '' &&
                                      lstLieuDung.txtToi.text == '')) {
                                    messageBox.show_nackbar(
                                        message: 'Chưa nhập liều dùng cho: ' +
                                            lstLieuDung.medic['namevn']);

                                    return;
                                  }
                                  var lstChiDan =
                                      lstFindeMedic[selectIndexFind.value];
                                  if ((lstChiDan.txtChiDan.text == '')) {
                                    messageBox.show_nackbar(
                                        message: 'Chưa nhập chỉ dẫn cho: ' +
                                            lstChiDan.medic['namevn']);

                                    try {
                                      FocusScope.of(context).requestFocus(
                                          lstChiDan.txtChiDanFocusNode);
                                    } catch (e) {}
                                    return;
                                  }
                                  /* #endregion */

                                  lstMedic.add(
                                    new itemKeDon(
                                        medic: lstFindeMedic[index].medic,
                                        Sang: lstFindeMedic[index].txtSang.text,
                                        Trua: lstFindeMedic[index].txtTrua.text,
                                        Chieu:
                                            lstFindeMedic[index].txtChieu.text,
                                        Toi: lstFindeMedic[index].txtToi.text,
                                        LieuDung: lstFindeMedic[index]
                                            .txtChiDan
                                            .text),
                                  );
                                  CommonConsts.showdismiss();
                                  messageBox.show_nackbar(
                                      message: 'Thuốc đã được thêm vào toa',
                                      iconwarning: TypeIconWarning.info);
                                  FocusManager.instance.primaryFocus!.unfocus();
                                } else {
                                  messageBox.show_nackbar(
                                      message: 'Thuốc đã có trong toa',
                                      iconwarning: TypeIconWarning.info);
                                  FocusManager.instance.primaryFocus!.unfocus();
                                }
                              },
                              icon: lstMedic
                                          .where((p0) =>
                                              p0.medic['itemid']
                                                  .toString()
                                                  .toLowerCase() ==
                                              lstFindeMedic[index]
                                                  .medic['itemid']
                                                  .toString()
                                                  .toLowerCase())
                                          .length <=
                                      0
                                  ? Icon(
                                      Icons.file_download_sharp,
                                      color: Colors.blue,
                                    )
                                  : Icon(
                                      Icons.check_circle_outlined,
                                      color: Colors.green,
                                    ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Visibility(
                    visible: selectIndexFind.value == index,
                    child: Column(
                      children: [
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        _buildTextLieuDung_find(
                                            width: Get.width * 0.22,
                                            title: 'Sáng',
                                            color:
                                                selectIndexFind.value == index
                                                    ? Colors.green
                                                    : CommonConsts.prkColor,
                                            controller:
                                                lstFindeMedic[index].txtSang),
                                        _buildTextLieuDung_find(
                                            width: Get.width * 0.22,
                                            title: 'Trưa',
                                            color:
                                                selectIndexFind.value == index
                                                    ? Colors.green
                                                    : CommonConsts.prkColor,
                                            controller:
                                                lstFindeMedic[index].txtTrua),
                                        _buildTextLieuDung_find(
                                            title: 'Chiều',
                                            width: Get.width * 0.23,
                                            color:
                                                selectIndexFind.value == index
                                                    ? Colors.green
                                                    : CommonConsts.prkColor,
                                            controller:
                                                lstFindeMedic[index].txtChieu),
                                        _buildTextLieuDung_find(
                                            width: Get.width * 0.22,
                                            title: 'Tối',
                                            color:
                                                selectIndexFind.value == index
                                                    ? Colors.green
                                                    : CommonConsts.prkColor,
                                            controller:
                                                lstFindeMedic[index].txtToi),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: Get.width * 0.8,
                              child: TextField(
                                focusNode:
                                    lstFindeMedic[index].txtChiDanFocusNode,
                                controller: lstFindeMedic[index].txtChiDan,
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(
                                        color: selectIndexFind.value == index
                                            ? Colors.green
                                            : CommonConsts.prkColor),
                                decoration: InputDecoration(
                                    counterStyle: TextStyle(
                                      height: double.minPositive,
                                    ),
                                    counterText: "",
                                    hintText: 'Nhập chỉ dẫn dùng thuốc...'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
