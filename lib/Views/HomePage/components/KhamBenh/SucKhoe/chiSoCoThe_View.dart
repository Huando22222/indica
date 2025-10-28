import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:syncfusion_flutter_charts/charts.dart' as charts;
import 'package:fomes_mobile/Consts/Fonts.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class chiSoCoThe_View extends StatelessWidget {
  chiSoCoThe_View({Key? key}) : super(key: key);
  final txtNgayGhi = TextEditingController();
  final txtNhietDo = TextEditingController();
  final txtSpo2 = TextEditingController();
  final txtNhipTho = TextEditingController();
  final txtChieuCao = TextEditingController();
  final txtCanNang = TextEditingController();
  final txtBmi = TextEditingController();
  final txtMach = TextEditingController();
  final txtHaTamThu = TextEditingController();
  final txtHaTamTTruong = TextEditingController();
  final txtPhanLoai = TextEditingController();
  final listChiSoCoThe = [].obs;
  final utils = CommonFunts();
  final Regid = ''.obs;
  final pageIndex = 1.obs;
  final pageCount = 0.obs;

  final maskDouble = new MaskTextInputFormatter(
      mask: '##.#',
      filter: {"#": RegExp(r'[0-9]')},
      type: MaskAutoCompletionType.lazy);
  final maskDoubleHeight = new MaskTextInputFormatter(
      mask: '###',
      filter: {"#": RegExp(r'[0-9]')},
      type: MaskAutoCompletionType.lazy);
  final maskInt = new MaskTextInputFormatter(
      mask: '##',
      filter: {"#": RegExp(r'[0-9]')},
      type: MaskAutoCompletionType.lazy);
  getChiSoCoThe() async {
    //CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    khamBenhController kbCtrl = Get.find();
    var res = await kbCtrl.Get_ListREG004Paging(pageindex: pageIndex.value);
    if (res.Succeeded) {
      listChiSoCoThe.value = CommonFunts.TolowerAllkeys(res.Data);
      pageCount.value = res.Data[0]['pages'];
    }

    CommonConsts.showdismiss();
  }

  getChiSoCoThe_byDate() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    String date = CommonFunts.convertDateString(txtNgayGhi.text);
    var res = await ptCtrl.Get_ChiSoCoThe(date: date);
    if (res.Succeeded) {
      res.Data = CommonFunts.convertTolowerAllkeys(res.Data);
      Regid.value = res.Data['regid'] ?? '';
      txtNhietDo.text = CommonFunts.toDouble(res.Data['temper'].toString()) > 0
          ? CommonFunts.toDouble(res.Data['temper'].toString()).toString()
          : '';
      txtSpo2.text = CommonFunts.toDouble(res.Data['spo2'].toString()) > 0
          ? CommonFunts.toDouble(res.Data['spo2'].toString()).toString()
          : '';
      ;
      txtNhipTho.text = CommonFunts.toInt(res.Data['breath'].toString()) > 0
          ? CommonFunts.toInt(res.Data['breath'].toString()).toString()
          : '';
      txtChieuCao.text = CommonFunts.toDouble(res.Data['height'].toString()) > 0
          ? CommonFunts.toDouble(res.Data['height'].toString()).toString()
          : '';
      txtCanNang.text = CommonFunts.toDouble(res.Data['weight'].toString()) > 0
          ? CommonFunts.toDouble(res.Data['weight'].toString()).toString()
          : '';
      txtBmi.text = CommonFunts.toDouble(res.Data['bmi'].toString()) > 0
          ? CommonFunts.toDouble(res.Data['bmi'].toString()).toString()
          : '';
      txtMach.text = CommonFunts.toInt(res.Data['pulse'].toString()) > 0
          ? CommonFunts.toInt(res.Data['pulse'].toString()).toString()
          : '';
      txtHaTamThu.text =
          res.Data['ha_tthu'] == null ? '' : res.Data['ha_tthu'].toString();
      txtHaTamTTruong.text = res.Data['ha_ttruong'] == null
          ? ''
          : res.Data['ha_ttruong'].toString();
      txtPhanLoai.text = res.Data['healthtype'] == null
          ? ''
          : res.Data['healthtype'].toString();
    }
    CommonConsts.showdismiss();
  }

  saveChiSo() async {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    var res = await ptCtrl.Commit_ChiSoCoThe(
        date: CommonFunts.convertDateString(txtNgayGhi.text),
        temper: CommonFunts.toDouble(txtNhietDo.text),
        spO2: CommonFunts.toDouble(txtSpo2.text),
        breath: CommonFunts.toInt(txtNhipTho.text),
        height: CommonFunts.toDouble(txtChieuCao.text),
        weight: CommonFunts.toDouble(txtCanNang.text),
        bmi: CommonFunts.toDouble(txtBmi.text),
        pulse: CommonFunts.toInt(txtMach.text),
        bloodpressure: txtHaTamThu.text != ''
            ? txtHaTamThu.text + "/" + txtHaTamTTruong.text
            : "",
        healthtype: txtPhanLoai.text);
    if (res.Succeeded) {
      messageBox.show_nackbar(
          message: keyLang.a_64_cap_nhat_thanh_cong.tr,
          iconwarning: TypeIconWarning.info);

      getChiSoCoThe();
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (txtNgayGhi.text == '')
      txtNgayGhi.text =
          CommonFunts.toDateTime(DateTime.now(), formatDate: 'dd/MM/yyyy');
    getChiSoCoThe_byDate();
    getChiSoCoThe();
    return SafeArea(
      child: GestureDetector(
        onTap: FocusManager.instance.primaryFocus?.unfocus,
        child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                keyLang.a_27_CHI_SO_CO_THE.tr,
                style: CommonConsts.TextStyle_Font01,
              ),
            ),
            body: SingleChildScrollView(
              reverse: false,
              child: Container(
                height: Get.height - 80,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Container(
                          height: 300, child: _buildGhiChiSo(context)),
                    ),
                    _buildXemNgayTruoc(),
                    Expanded(
                      child: Column(
                        children: [
                          Expanded(
                            child: Obx(
                              () => Container(
                                child: charts.SfCartesianChart(
                                    series: <CartesianSeries<chiSoCoThe,
                                        String>>[
                                      itemSeries(
                                          serieName: 'Chiều cao',
                                          keySeries: 'height',
                                          Visible: true,
                                          data: listChiSoCoThe),
                                      itemSeries(
                                          serieName: 'Cân nặng',
                                          Visible: true,
                                          keySeries: 'weight',
                                          data: listChiSoCoThe),
                                      itemSeries(
                                          serieName: 'BMI',
                                          Visible: false,
                                          keySeries: 'bmi',
                                          data: listChiSoCoThe),
                                      itemSeries(
                                          serieName: 'Nhiệt độ',
                                          keySeries: 'temper',
                                          Visible: false,
                                          data: listChiSoCoThe),
                                      itemSeries(
                                          serieName: 'Spo2',
                                          keySeries: 'spo2',
                                          Visible: false,
                                          data: listChiSoCoThe),
                                      itemSeries(
                                          serieName: 'Nhịp thở',
                                          keySeries: 'breath',
                                          Visible: false,
                                          data: listChiSoCoThe),
                                      itemSeries(
                                          serieName: 'Mạch',
                                          Visible: false,
                                          keySeries: 'pulse',
                                          data: listChiSoCoThe),
                                      itemSeries(
                                          serieName: 'HA T.trương',
                                          Visible: false,
                                          keySeries: 'ha_ttruong',
                                          data: listChiSoCoThe),
                                      itemSeries(
                                          serieName: 'HA T.thu',
                                          Visible: false,
                                          keySeries: 'ha_tthu',
                                          data: listChiSoCoThe)
                                    ],
                                    //primaryXAxis: charts.NumericAxis(isVisible: false),
                                    primaryXAxis: CategoryAxis(),
                                    //primaryYAxis: charts.NumericAxis(isVisible: false),
                                    legend: charts.Legend(
                                        isVisible: true,
                                        position:
                                            charts.LegendPosition.bottom)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }

  charts.SplineSeries<chiSoCoThe, String> itemSeries(
      {required String serieName,
      required keySeries,
      required bool Visible,
      required List<dynamic> data}) {
    List<chiSoCoThe> dataSource = [];
    for (int i = 0; i < data.length; i++) {
      chiSoCoThe csct = chiSoCoThe(
          CommonFunts.toDateTime(data[i]['regdate'].toString(),
              formatDate: 'dd-MM-yy'),
          utils.convertToDouble(data[i][keySeries]));
      dataSource.add(csct);
    }
    return charts.SplineSeries<chiSoCoThe, String>(
        // isVisible: Visible,
        name: serieName,
        dataSource: dataSource,
        xValueMapper: (chiSoCoThe csct, _) => csct.lanDo,
        yValueMapper: (chiSoCoThe csct, _) => csct.chiSo,
        markerSettings: charts.MarkerSettings(
            isVisible: true,
            height: 6,
            width: 6,
            shape: charts.DataMarkerType.circle,
            borderWidth: 3,
            borderColor: Colors.red),
        dataLabelSettings: charts.DataLabelSettings(isVisible: true));
  }

  Row checkItem({required String title, required RxBool value}) {
    return Row(
      children: [
        Obx(
          () => Checkbox(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(3))),
              fillColor: MaterialStateProperty.all(Colors.green),
              value: value.value,
              onChanged: (val) {
                value.value = val ?? false;
              }),
        ),
        Text(
          title,
          style: TextStyle(
              fontFamily: Fonts.DidactGothic, fontWeight: FontWeight.normal),
        ),
      ],
    );
  }

  _buildGhiChiSo(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
            height: 35,
            width: Get.width,
            decoration: CommonConsts.decorPanelFunctionTop(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Thêm chỉ số',
                style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                    color: CommonConsts.prkColor),
              ),
            ),
          ),
        ),
        Expanded(
            child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: CommonConsts.decorIconMain(),
            child: Column(
              children: [
                Row(
                  children: [_buildNgayGhi(context)],
                )
              ],
            ),
          ),
        ))
      ],
    );
  }

  _buildXemNgayTruoc() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
          height: 35,
          decoration: CommonConsts.decorPanelFunctionTop(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton(
                  style: OutlinedButton.styleFrom(side: BorderSide.none),
                  onPressed: () {
                    if (pageIndex.value > 1) {
                      pageIndex.value = pageIndex.value - 1;
                      getChiSoCoThe();
                    }
                  },
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.blue,
                  )),
              Obx(() => Text(
                    'Trang ' +
                        pageIndex.value.toString() +
                        '/' +
                        pageCount.value.toString(),
                    style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                        color: CommonConsts.prkColor),
                  )),
              OutlinedButton(
                  style: OutlinedButton.styleFrom(side: BorderSide.none),
                  onPressed: () {
                    if (pageIndex.value < pageCount.value) {
                      pageIndex.value = pageIndex.value + 1;
                      getChiSoCoThe();
                    }
                  },
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.blue,
                  ))
            ],
          )),
    );
  }

  _buildNgayGhi(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(
          children: [
            Text(
              'Ngày',
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: CommonConsts.prkColor),
            ),
            SizedBox(
              width: 8,
            ),
            Container(
              height: 30,
              width: 120,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: [BoxShadow(color: Colors.black38, blurRadius: 1)]),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Center(
                  child: TextFormField(
                      controller: txtNgayGhi,
                      decoration: InputDecoration(
                        enabledBorder:
                            OutlineInputBorder(borderSide: BorderSide.none),
                        focusedBorder:
                            OutlineInputBorder(borderSide: BorderSide.none),
                      ),
                      //controller: txtDate,
                      style: CommonConsts.TextStyle_Font01.copyWith(
                          color: CommonConsts.prkColor),
                      textAlign: TextAlign.center,
                      readOnly: false,
                      keyboardType: TextInputType.none,
                      onTap: () {
                        showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(DateTime.now().year + 10))
                            .then((value) async {
                          if (value != null) {
                            txtNgayGhi.text = CommonFunts.toDateTime(value,
                                formatDate: "dd/MM/yyyy");
                            getChiSoCoThe_byDate();
                            FocusManager.instance.primaryFocus?.unfocus();
                          }
                        });
                      }),
                ),
              ),
            ),
            SizedBox(
              width: 8,
            ),
            Obx(() => Visibility(
                  visible: Regid.value == '',
                  child: SizedBox(
                      width: 110,
                      height: 30,
                      child: ElevatedButton(
                          onPressed: () {
                            if (txtHaTamThu.text != '' &&
                                txtHaTamTTruong.text == '') {
                              messageBox.show_nackbar(
                                  message:
                                      'Huyết áp tâm trương không được rỗng!');
                            } else if (txtHaTamTTruong.text != '' &&
                                txtHaTamThu.text == '') {
                              messageBox.show_nackbar(
                                  message: 'Huyết áp tâm thu không được rỗng!');
                            } else {
                              saveChiSo();
                            }
                          },
                          child: Text('Lưu chỉ số'))),
                )),
            Obx(() => Visibility(
                  visible: Regid.value != '',
                  child: SizedBox(
                      width: 140,
                      height: 30,
                      child: Center(
                        child: Text(
                          'Mã hồ sơ: ' +
                              (Regid.value != ''
                                  ? Regid.value.substring(4)
                                  : ""),
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: CommonConsts.prkColor, fontSize: 13.5),
                        ),
                      )),
                ))
          ],
        ),
        SizedBox(
          height: 15,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildTextField(context, 'Nhiệt độ', txtNhietDo,
                formater: [maskDouble], readOnly: Regid != ''),
            SizedBox(
              width: 5,
            ),
            _buildTextField(context, 'Spo2', txtSpo2,
                readOnly: Regid != '', formater: [maskDouble]),
            SizedBox(
              width: 5,
            ),
            _buildTextField(context, 'Nhịp thở', txtNhipTho,
                readOnly: Regid != '', formater: [maskInt]),
          ],
        ),
        SizedBox(
          height: 15,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildTextField(context, 'Chiều cao', txtChieuCao,
                readOnly: Regid != '',
                formater: [maskDoubleHeight], onChanged: (value) {
              if (CommonFunts.toDouble(txtCanNang.text) > 0 ||
                  CommonFunts.toDouble(txtChieuCao.text) > 0) {
                if (CommonFunts.toDouble(txtChieuCao.text) > 0) {
                  txtBmi.text = (CommonFunts.toDouble(txtCanNang.text) /
                          ((CommonFunts.toDouble(txtChieuCao.text) *
                                  CommonFunts.toDouble(txtChieuCao.text)) *
                              0.0001))
                      .toStringAsFixed(2);
                } else {
                  txtBmi.text = "0";
                }
              }
            }),
            SizedBox(
              width: 5,
            ),
            _buildTextField(context, 'Cân nặng', txtCanNang,
                readOnly: Regid != '',
                formater: [maskDouble], onChanged: (value) {
              if (CommonFunts.toDouble(txtCanNang.text) > 0 ||
                  CommonFunts.toDouble(txtChieuCao.text) > 0) {
                txtBmi.text = (CommonFunts.toDouble(txtCanNang.text) /
                        ((CommonFunts.toDouble(txtChieuCao.text) *
                                CommonFunts.toDouble(txtChieuCao.text)) *
                            0.0001))
                    .toStringAsFixed(2);
              }
            }),
            SizedBox(
              width: 5,
            ),
            _buildTextField(context, 'BMI', txtBmi, readOnly: true),
          ],
        ),
        SizedBox(
          height: 15,
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildTextField(context, 'Mạch', txtMach,
                formater: [maskInt], readOnly: Regid != ''),
            SizedBox(
              width: 5,
            ),
            _buildTextField(context, 'Huyết áp tâm thu', txtHaTamThu,
                readOnly: Regid != '', inputType: TextInputType.text),
            SizedBox(
              width: 5,
            ),
            _buildTextField(context, 'Huyết áp tâm trương', txtHaTamTTruong,
                readOnly: Regid != '', inputType: TextInputType.text),
            // SizedBox(
            //   width: 5,
            // ),
            // _buildTextField(context, 'Phân loại', txtPhanLoai,
            //     inputType: TextInputType.text),
          ],
        )
      ]),
    );
  }

  _buildTextField(
      BuildContext context, String title, TextEditingController txtCtrler,
      {double? width,
      TextInputType? inputType,
      Function(String)? onChanged,
      bool? readOnly,
      List<TextInputFormatter>? formater}) {
    return Row(
      children: [
        SizedBox(
          width: 60,
          child: Text(
            title,
            style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                color: CommonConsts.prkColor, fontSize: 12),
          ),
        ),
        SizedBox(
          width: 5,
        ),
        SizedBox(
          width: width ?? 45,
          child: TextFormField(
              controller: txtCtrler,
              decoration: new InputDecoration(
                fillColor: Colors.white,
                border: InputBorder.none,
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5.0)),
                    borderSide: BorderSide(color: Colors.blue)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5.0)),
                    borderSide: BorderSide(color: Colors.green)),
                filled: true,
                contentPadding:
                    EdgeInsets.only(bottom: 5.0, left: 5.0, right: 5.0),
              ),
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: CommonConsts.prkColor, fontSize: 13),
              textAlign: TextAlign.center,
              readOnly: readOnly ?? false,
              inputFormatters: formater != null ? formater : null,
              keyboardType: inputType ?? TextInputType.number,
              onChanged: onChanged),
        )
      ],
    );
  }
}

class chiSoCoThe {
  final String lanDo;
  final double chiSo;
  chiSoCoThe(this.lanDo, this.chiSo);
}
