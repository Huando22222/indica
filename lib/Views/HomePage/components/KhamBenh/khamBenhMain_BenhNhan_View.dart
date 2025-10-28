import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/TuVan/nhomTuVan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/ChiSoXN/chiSoXetNghiemBenhNhanh_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/DatLich/datLich_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultKinhLac_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultServiceXetNghiem_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultService_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/PhanHoi/phanHoi.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/SucKhoe/chiSoCoThe_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/lichSuDungThuoc_BenhNhan.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:fomes_mobile/Views/TemplateUI/qrScanner.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:syncfusion_flutter_charts/charts.dart' as charts;
import 'package:fomes_mobile/Consts/Fonts.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class khamBenhMain_BenhNhan_View extends StatelessWidget {
  khamBenhMain_BenhNhan_View({Key? key}) : super(key: key);

  final listChiSoCoThe = [].obs;
  final lstSeries = <String>[].obs;
  final lstKetQuaXetNghiem = [].obs;
  final listLichHen = [].obs;
  final listExDate = [].obs;
  final listService = [].obs;
  final utils = CommonFunts();
  final selectIndexExDate = 0.obs;
  final selectIndexExService = 0.obs;
  final grpLichSuOption = 0.obs;
  final ClassLichSuToaThoc = lichSuDungThuoc_BenhNhan();

  getChiSoCoThe(String ptnId) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    khamBenhController kbCtrl = Get.find();
    var res = await kbCtrl.Get_ListREG004();
    if (res.Succeeded)
      listChiSoCoThe.value = CommonFunts.TolowerAllkeys(res.Data);
    CommonConsts.showdismiss();
  }

  get_KetquaXetNghiem(String kitid) async {
    Patient_Controler kbCltr = Get.find();
    lstKetQuaXetNghiem.value = [];
    var res = await kbCltr.Get_KetQuaXetNghiem(
        pageIndex: 1, kitid: kitid, pagesize: 3);
    if (res.Succeeded) {
      lstKetQuaXetNghiem.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
      lstSeries.clear();
      for (var i = 0; i < lstKetQuaXetNghiem.length; i++) {
        for (String key in (lstKetQuaXetNghiem[i].keys)) {
          if (!lstSeries.contains(key) &&
              key != 'created_at' &&
              key != 'pages') {
            lstSeries.add(key);
          }
        }
      }
    }
  }

  getListExDate() async {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    var res = await ptCtrl.Get_ListExDate();
    if (res.Succeeded) {
      listExDate.value = CommonFunts.TolowerAllkeys(res.Data);
    }
    if (listExDate.length > 0) {
      getListSerVice();
    }
  }

  getListSerVice() async {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    String exDate = CommonFunts.toDateTime(
        listExDate[selectIndexExDate.value]['exdate'],
        formatDate: 'yyyy-MM-dd');
    var res = await ptCtrl.Get_ListExServicebyUserName(exDate: exDate);
    if (res.Succeeded) {
      listService.value = CommonFunts.TolowerAllkeys(res.Data);
    }
  }

  GetLichHen() async {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    var res = await ptCtrl.Get_Sche002byUserName();
    if (res.Succeeded) {
      listLichHen.value = CommonFunts.TolowerAllkeys(res.Data);
    }
  }

  RefreshData() async {
    Global_Controller gbl_c =
        Get.find(tag: CommonConsts.tag_MainGlobal_Controller);
    BottomNav_Controller navCtrl = Get.find();
    Timer.periodic(Duration(minutes: 1), (timer) async {
      if (navCtrl.tabIndex.value == 2) {
        if (!gbl_c.isDisconnectServer.value) {
          await getListExDate();
          await GetLichHen();
        }
      } else {
        print('cancel get lich hen kham benh');
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    SignIn_Controller sign = Get.find();
    ClassLichSuToaThoc.pntid.value = sign.PTNID.value;
    getChiSoCoThe(sign.PTNID.value);
    get_KetquaXetNghiem('ALL');
    GetLichHen();
    getListExDate();
    RefreshData();
    ClassLichSuToaThoc.getListExDateToaThuoc();
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          final shouldPop = await onPressBack(context);
          return shouldPop ?? false;
        },
        child: Scaffold(
            body: Stack(children: [
          Container(
            width: Get.width,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Obx(() => Expanded(
                        child: Center(
                          child: Text(
                            sign.ptnname.value == 'null'
                                ? ''
                                : sign.ptnname.value,
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: Colors.white, fontSize: 22),
                          ),
                        ),
                      )),
                  SizedBox(
                      width: 50,
                      child: InkWell(
                        onTap: () async {
                          CommonConsts.showWaitData(
                              keyLang.a_68_Dang_tai_du_lieu.tr);
                          await getListExDate();
                          await GetLichHen();
                          CommonConsts.showdismiss();
                        },
                        child: Icon(
                          FontAwesomeIcons.clockRotateLeft,
                          color: Colors.white,
                        ),
                      ))
                ],
              ),
            ),
            height: 80,
            decoration: CommonConsts.decorAppbar,
          ),
          headerFuntion(
            reloadData: () async {
              await getListExDate();
              await GetLichHen();
            },
          ),
          Padding(
            padding: const EdgeInsets.only(top: 110, bottom: 10),
            child: Container(
              child: SingleChildScrollView(
                child: Obx(() => Column(
                      children: [
                        Visibility(
                          visible: sign.PTNID.value != '',
                          child: Row(
                            children: [
                              _buildChartChiSoCoThe(),
                              _buildChartChiSoXetNghiem()
                            ],
                          ),
                        ),
                        Obx(() => Visibility(
                            visible: listLichHen.length > 0,
                            child: _buildLichHen(
                              listLichHen: listLichHen,
                            ))),
                        Visibility(
                          visible: sign.PTNID.value != '',
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Container(
                                padding: const EdgeInsets.only(left: 10),
                                height: 40,
                                decoration:
                                    CommonConsts.decorPanelGroupKhamBenh(),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Radio(
                                              value: 0,
                                              groupValue: grpLichSuOption.value,
                                              onChanged: (val) {
                                                grpLichSuOption.value =
                                                    int.parse(val.toString());
                                              }),
                                          Text(
                                            'Lịch sử khám bệnh',
                                            style: CommonConsts
                                                    .TextStyle_Font01_Regular
                                                .copyWith(
                                                    color:
                                                        CommonConsts.prkColor),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Radio(
                                              value: 1,
                                              groupValue: grpLichSuOption.value,
                                              onChanged: (val) {
                                                grpLichSuOption.value =
                                                    int.parse(val.toString());
                                              }),
                                          Text(
                                            'Lịch sử toa thuốc',
                                            style: CommonConsts
                                                    .TextStyle_Font01_Regular
                                                .copyWith(
                                                    color:
                                                        CommonConsts.prkColor),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                        ),
                        sign.PTNID.value == ''
                            ? Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(
                                  child: ElevatedButton(
                                      onPressed: () async {
                                        var res =
                                            await Get.to(() => qrScanner());
                                        SignIn_Controller sig = Get.find();
                                        String source = r"^[/]" +
                                            sig.DCOMID.value +
                                            r"PT[0-9]{11}[\\]$";
                                        final ptnRegx = RegExp(source);
                                        if (ptnRegx.hasMatch(res
                                            .toString())) //đúng với định dạng mã bệnh nhân
                                        {
                                          CommonConsts.showWaitData(
                                              'Đang kết nối');
                                          //gửi OTP hoặc email?
                                          Patient_Controler kbCltr = Get.find();
                                          String ptnId = res
                                              .toString()
                                              .replaceFirst('/', '')
                                              .replaceFirst('\\', '');
                                          var r =
                                              await kbCltr.Mock_UserforPatient(
                                                  ptnId: ptnId);
                                          if (r.Succeeded) {
                                            CommonConsts.showdismiss();
                                            messageBox.show_nackbar(
                                                message:
                                                    'Kết nối tài khoản thành công',
                                                iconwarning:
                                                    TypeIconWarning.info);

                                            Patient_Controler ptCtrl =
                                                Get.find();
                                            var ptnIfo =
                                                await ptCtrl.Get_InfoPatient();
                                            if (ptnIfo.Succeeded) {
                                              sig.PTNID.value =
                                                  ptnIfo.Data["ptnid"] ?? '';
                                              sig.ptnname.value =
                                                  ptnIfo.Data["ptnname"] ?? '';
                                              sig.ptnphone.value =
                                                  ptnIfo.Data["ptnphone"] ?? '';
                                              sig.infoSaveUser['PTNID'] =
                                                  ptnIfo.Data['ptnid'];
                                              sig.infoSaveUser['ptnname'] =
                                                  ptnIfo.Data['ptnname'];
                                              sig.infoSaveUser['ptnphone'] =
                                                  ptnIfo.Data['ptnphone'];
                                              var storage = GetStorage();
                                              storage.write('loginInfo',
                                                  sig.infoSaveUser);
                                              getChiSoCoThe(sign.PTNID.value);
                                              get_KetquaXetNghiem('ALL');
                                              GetLichHen();
                                              getListExDate();
                                              ClassLichSuToaThoc
                                                  .getListExDateToaThuoc();
                                            }
                                          } else {
                                            CommonConsts.showdismiss();
                                            if (r.Message == '200') {
                                              messageBox.show_nackbar(
                                                  message:
                                                      'Bệnh nhân này đã có tài khoản kết nối',
                                                  iconwarning: Icon(
                                                    FontAwesomeIcons
                                                        .circleExclamation,
                                                    color: Colors.yellow,
                                                  ));
                                            }
                                          }
                                        }
                                      },
                                      child: Text('Kết nối phòng khám')),
                                ),
                              )
                            : (grpLichSuOption.value == 0
                                ? buildLichSuKhamBenh()
                                : ClassLichSuToaThoc.buildLichSuToaThuoc(
                                    height: Get.height * 0.35))
                      ],
                    )),
              ),
            ),
          ),
        ])),
      ),
    );
  }

  Column buildLichSuKhamBenh() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
              height: 45,
              // color: Colors.blue,
              child: Obx(() => ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: listExDate.length,
                  itemBuilder: ((context, index) {
                    return _buildItemDate(listExDate[index], index);
                  })))),
        ),
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
              decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.all(Radius.circular(8.0))),
              height: Get.height * 0.35,
              child: Obx(() => ListView.builder(
                  itemCount: listService.length,
                  itemBuilder: ((context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 2.0),
                      child:
                          _buildItemLichSuKhamBenh(listService[index], index),
                    );
                  })))),
        )
      ],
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
              formatDate: 'dd-MM'),
          utils.convertToDouble(data[i][keySeries]));
      dataSource.add(csct);
    }
    return charts.SplineSeries<chiSoCoThe, String>(
        // isVisible: Visible,
        name: serieName,
        dataSource: dataSource,
        xValueMapper: (chiSoCoThe sale, _) => sale.lanDo,
        yValueMapper: (chiSoCoThe sl, _) => sl.chiSo,
        markerSettings: charts.MarkerSettings(
            isVisible: true,
            height: 6,
            width: 6,
            shape: charts.DataMarkerType.circle,
            borderWidth: 3,
            borderColor: Colors.red),
        dataLabelSettings: charts.DataLabelSettings(isVisible: true));
  }

  charts.SplineSeries<chiSoXetNghiem, String> itemSeriesXetNghiem(
      {required String serieName,
      required keySeries,
      required bool Visible,
      required List<dynamic> data}) {
    List<chiSoXetNghiem> dataSource = [];
    for (int i = 0; i < data.length; i++) {
      chiSoXetNghiem csct = chiSoXetNghiem(
          CommonFunts.toDateTime(data[i]['created_at'].toString(),
              formatDate: 'dd-MM'),
          utils.convertToDouble(data[i][keySeries]));
      dataSource.add(csct);
    }
    return charts.SplineSeries<chiSoXetNghiem, String>(
        // isVisible: Visible,
        name: serieName,
        dataSource: dataSource,
        xValueMapper: (chiSoXetNghiem sale, _) => sale.lanDo,
        yValueMapper: (chiSoXetNghiem sl, _) => sl.chiSo,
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

  _buildChartChiSoCoThe() {
    return Container(
      height: 200,
      width: Get.width * 0.5,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
              padding: const EdgeInsets.only(left: 5),
              decoration: CommonConsts.decorPanelGroupKhamBenh(),
              height: 40,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    keyLang.a_27_CHI_SO_CO_THE.tr,
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: CommonConsts.prkColor, fontSize: 13),
                  ),
                  OutlinedButton(
                      onPressed: () {
                        Get.to(() => chiSoCoThe_View());
                      },
                      style: OutlinedButton.styleFrom(side: BorderSide.none),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Chi tiết',
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: Colors.green, fontSize: 11),
                          ),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.green,
                            size: 18,
                          )
                        ],
                      ))
                ],
              ),
            ),
          ),
          Expanded(
            child: Obx(
              () => Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CommonConsts.decorPanelFunctionTop(),
                  child: charts.SfCartesianChart(
                    series: <CartesianSeries<chiSoCoThe, String>>[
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
                        position: charts.LegendPosition.bottom),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildChartChiSoXetNghiem() {
    return Container(
        height: 200,
        width: Get.width * 0.5,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Container(
                padding: const EdgeInsets.only(left: 5),
                decoration: CommonConsts.decorPanelGroupKhamBenh(),
                height: 40,
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Xét nghiệm',
                      style: CommonConsts.TextStyle_Font01.copyWith(
                          color: CommonConsts.prkColor, fontSize: 13),
                    ),
                    OutlinedButton(
                        onPressed: () {
                          Get.to(() => chiSoXetNghiemBenhNhanh_View());
                        },
                        style: OutlinedButton.styleFrom(side: BorderSide.none),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Chi tiết',
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  color: Colors.green, fontSize: 11),
                            ),
                            Icon(
                              Icons.arrow_forward_rounded,
                              color: Colors.green,
                              size: 20,
                            )
                          ],
                        ))
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Obx(() => Container(
                      decoration: CommonConsts.decorPanelFunctionTop(),
                      child: charts.SfCartesianChart(
                        series: <charts.CartesianSeries>[
                          for (int i = 0; i < lstSeries.length; i++)
                            itemSeriesXetNghiem(
                                serieName: lstSeries[i],
                                keySeries: lstSeries[i],
                                Visible: true,
                                data: lstKetQuaXetNghiem)
                        ],
                        //primaryXAxis: charts.NumericAxis(isVisible: false),
                        primaryXAxis: CategoryAxis(),
                        //primaryYAxis: charts.NumericAxis(isVisible: false),
                        legend: charts.Legend(
                            isVisible: true,
                            position: charts.LegendPosition.bottom),
                      ),
                    )),
              ),
            )
          ],
        ));
  }

  Widget _buildItemLichSuKhamBenh(dynamic data, int index) {
    return Container(
      decoration: CommonConsts.decorItemList(),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 10),
        onTap: () {
          selectIndexExService.value = index;
        },
        title: Text(
          data['sernamevn'],
          style: CommonConsts.TextStyle_titileListView.copyWith(
              color: CommonConsts.prkColor),
        ),
        trailing: data['isreport'] == true
            ? OutlinedButton(
                onPressed: () {
                  if (data['isreport'] == true) {
                    if (CommonConsts.FOMESCurrentType ==
                        CommonConsts.FOMES_STYPE) {
                      Get.to(() => resultService_View(), arguments: data);
                    } else if (CommonConsts.FOMESCurrentType ==
                        CommonConsts.FOMES_TYPE) {
                      if (data['grptype'] == 4) {
                        Get.to(() => resultKinhLac_View(), arguments: data);
                      } else if (data['sernamevn'] != 'Xét nghiệm') {
                        Get.to(() => resultService_View(), arguments: data);
                      } else if (data['sernamevn'] == 'Xét nghiệm') {
                        Get.to(() => resultServiceXetNghiem_View(),
                            arguments: data);
                      }
                    }
                  }
                },
                style: OutlinedButton.styleFrom(side: BorderSide.none),
                child: wg_trailingDetail(
                    witdth: 90,
                    detailText: 'Kết quả',
                    color: CommonConsts.prkColor,
                    icon: Icon(
                      Icons.view_timeline_outlined,
                      color: Colors.blue,
                      size: 25,
                    )),
              )
            : Text(''),
      ),
    );
  }

  _buildItemDate(dynamic data, int index) {
    return InkWell(
      onTap: () {
        selectIndexExDate.value = index;
        listService.value = [];
        getListSerVice();
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 15),
        child: Obx(() => Container(
              decoration: BoxDecoration(
                color: selectIndexExDate.value == index
                    ? Colors.blue
                    : Colors.white,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.all(Radius.circular(10)),
                border: Border.all(width: 1, color: Colors.blue),
              ),
              width: 50,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    CommonFunts.toDateTime(data['exdate'], formatDate: 'yyyy'),
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: selectIndexExDate.value == index
                            ? Colors.white
                            : CommonConsts.prkColor,
                        fontSize: 14),
                  ),
                  Text(
                      CommonFunts.toDateTime(data['exdate'],
                          formatDate: 'dd/MM'),
                      style: CommonConsts.TextStyle_Font01.copyWith(
                          color: selectIndexExDate.value == index
                              ? Colors.white
                              : CommonConsts.prkColor)),
                ],
              ),
            )),
      ),
    );
  }

  onPressBack(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0))),
                content: Container(
                  height: 80,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Text(keyLang.a_53_Thong_Bao.tr,
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  fontSize: 16, color: CommonConsts.prkColor)),
                        ),
                      ),
                      Divider(
                        color: Colors.grey,
                        height: 4.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Center(
                          child: Text(keyLang.a_70_Ban_muon_thoat_ung_dung.tr,
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  fontSize: 16, color: Colors.blue)),
                        ),
                      )
                    ],
                  ),
                ),
                actions: <Widget>[
                  TextButton(
                      onPressed: () {
                        //Get.offAll(trangChuMain_View());
                        // Navigator.pop(context, true);
                        if (Platform.isIOS) {
                          exit(0);
                        } else {
                          SystemNavigator.pop();
                        }
                      },
                      child: Text(
                        keyLang.a_98_DongY.tr,
                        style: CommonConsts.TextStyle_Font01.copyWith(
                            fontSize: 16),
                      )),
                  TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text(keyLang.a_99_BoQua.tr,
                          style: CommonConsts.TextStyle_Font01.copyWith(
                              fontSize: 16))),
                ]));
  }
}

class headerFuntion extends StatelessWidget {
  headerFuntion({
    required this.reloadData,
    Key? key,
  }) : super(key: key);
  Function reloadData;
  @override
  Widget build(BuildContext context) {
    return Positioned(
        top: 50,
        left: Get.width * 0.02,
        width: Get.width * 0.96,
        height: 55,
        child: Container(
          decoration: CommonConsts.decorHeaderMenu,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildButtonHeader(
                  icon: Icon(
                    FontAwesomeIcons.calendarPlus,
                    color: Colors.green,
                  ),
                  title: 'Đặt hẹn',
                  onPressed: () async {
                    await Get.to(() => datLich_View());
                    reloadData();
                  }),
              SizedBox(
                width: 5,
              ),
              buildButtonHeader(
                  icon: Icon(
                    FontAwesomeIcons.personCircleQuestion,
                    color: Colors.green,
                  ),
                  title: 'Tư vấn',
                  onPressed: () {
                    Get.to(() => nhomTuVan_View());
                  }),
              buildButtonHeader(
                  icon: Icon(
                    FontAwesomeIcons.solidMessage,
                    color: Colors.green,
                  ),
                  title: 'Phản hồi',
                  onPressed: () {
                    Get.to(() => phanhoi_View());
                  }),
              SizedBox(
                width: 5,
              ),
            ],
          ),
          width: Get.width * 0.9,
          height: 50,
        ));
  }
}

Widget buildButtonHeader(
    {required String title,
    required Icon icon,
    required void Function()? onPressed}) {
  return Container(
    child: OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(side: BorderSide.none),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          SizedBox(
            height: 5,
          ),
          Text(
            title,
            style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                color: Color.fromARGB(255, 44, 145, 48), fontSize: 15),
          )
        ],
      ),
    ),
  );
}

class _buildLichHen extends StatelessWidget {
  _buildLichHen({required this.listLichHen, Key? key}) : super(key: key);
  final List listLichHen;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
              padding: const EdgeInsets.only(left: 10),
              decoration: CommonConsts.decorPanelGroupKhamBenh(),
              height: 40,
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Lịch hẹn',
                    style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                        color: CommonConsts.prkColor),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
              child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
                child: Obx(() => ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: listLichHen.length,
                    itemBuilder: (context, index) {
                      return _buildItemLichHen(listLichHen[index]);
                    }))),
          )),
        ],
      ),
    );
  }

  _buildItemLichHen(dynamic data) {
    return Padding(
      padding: const EdgeInsets.only(left: 5.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(10)),
          border:
              Border.all(width: 1, color: Color.fromARGB(255, 164, 220, 141)),
        ),
        width: Get.width * 0.7,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(width: 1.0, color: Colors.green))),
                  width: Get.width,
                  height: 25,
                  child: Center(
                    child: Text(
                      'Ngày: ' +
                          CommonFunts.toDateTime(data['apmt_date'],
                              formatDate: 'dd/MM/yyyy'),
                      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                          color: CommonConsts.prkColor),
                    ),
                  ),
                ),
                Positioned(
                  top: 3,
                  left: 3,
                  child: Icon(
                    data['done'] == false
                        ? FontAwesomeIcons.clockRotateLeft
                        : FontAwesomeIcons.check,
                    color: data['done'] == false ? Colors.amber : Colors.blue,
                    size: 15,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                          'Trạng thái: ' +
                              (data['done'] == false
                                  ? 'Chờ xác nhận'
                                  : 'Thành công'),
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: data['done'] == true
                                  ? CommonConsts.prkColor
                                  : Color.fromARGB(255, 243, 100, 33))),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Giờ hẹn: ',
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: CommonConsts.prkColor)),
                      Text(
                        CommonFunts.toTime(data['apmt_time'],
                            formatDate: 'HH:mm'),
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: Colors.blue),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Yêu cầu: ',
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: CommonConsts.prkColor)),
                      Expanded(
                        child: Text(
                          data['request'],
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: Colors.blue),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          softWrap: false,
                        ),
                      ),
                    ],
                  ),
                  Visibility(
                    visible: data['ex_empname'] != null,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tiếp nhận:',
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: CommonConsts.prkColor)),
                        Expanded(
                          child: Text(
                              data['ex_empname'] != null
                                  ? data['ex_emptitle'] +
                                      " " +
                                      data['ex_empname']
                                  : '',
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: Colors.blue)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class chiSoCoThe {
  final String lanDo;
  final double chiSo;
  chiSoCoThe(this.lanDo, this.chiSo);
}

class chiSoXetNghiem {
  final String lanDo;
  final double chiSo;
  chiSoXetNghiem(this.lanDo, this.chiSo);
}
