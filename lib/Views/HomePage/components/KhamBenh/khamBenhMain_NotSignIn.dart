import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/TuVan/nhomTuVan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/DatLich/datLich_View.dart';
import 'package:get/get.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';

class khamBenhMain_NotSignIn extends StatelessWidget {
  khamBenhMain_NotSignIn({Key? key}) : super(key: key);

  final listLichHen = [].obs;

  final utils = CommonFunts();

  GetLichHen() async {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    var res = await ptCtrl.Get_Sche002byUserName();
    if (res.Succeeded) {
      listLichHen.value = CommonFunts.TolowerAllkeys(res.Data);
    }
    // if (!Get.isRegistered<BottomNav_Controller>())
    //   Get.put(BottomNav_Controller);
    // BottomNav_Controller navCtrl = Get.find();
    // Timer.periodic(Duration(seconds: 15), (timer) async {
    //   if (navCtrl.tabIndex.value == 2) {
    //     var res = await ptCtrl.Get_Sche002byUserName();
    //     if (res.Succeeded) {
    //       listLichHen.value = CommonFunts.TolowerAllkeys(res.Data);
    //       print('get lich hen');
    //     }
    //   } else {
    //     print('cancel get lich hen kham benh');
    //     timer.cancel();
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    SignIn_Controller sign = Get.find();
    GetLichHen();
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
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 25.0),
                child: Text(
                  sign.ptnname.value,
                  style: CommonConsts.TextStyle_Font01.copyWith(
                      color: Colors.white, fontSize: 22),
                ),
              ),
            ),
            height: 80,
            decoration: CommonConsts.decorAppbar,
          ),
          Positioned(
              top: 50,
              left: Get.width * 0.02,
              width: Get.width * 0.96,
              height: 55,
              child: Container(
                decoration: CommonConsts.decorPanelFunctionTop(),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildButtonHeader(
                        title: 'Đặt hẹn',
                        onPressed: () {
                          if (sign.sigIn)
                            Get.to(() => datLich_View());
                          else {}
                        }),
                    SizedBox(
                      width: 5,
                    ),
                    buildButtonHeader(
                        title: 'Tư vấn',
                        onPressed: () {
                          Get.to(() => nhomTuVan_View());
                        }),
                    SizedBox(
                      width: 5,
                    ),
                  ],
                ),
                width: Get.width * 0.9,
                height: 50,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 110),
            child: Container(
              child: SingleChildScrollView(
                child: Obx(() => Column(
                      children: [
                        Visibility(
                            visible: listLichHen.length > 0,
                            child: _buildLichHen()),
                      ],
                    )),
              ),
            ),
          ),
        ])),
      ),
    );
  }

  _buildLichHen() {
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
                    color: Color.fromARGB(255, 197, 235, 244),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10)),
                  ),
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
                  child: Icon(
                    data['done'] == false
                        ? Icons.incomplete_circle_outlined
                        : Icons.done_outlined,
                    color: data['done'] == false
                        ? Color.fromARGB(255, 198, 181, 34)
                        : Colors.blue,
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
                                  fontSize: 16, color: Colors.brown)),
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

Widget buildButtonHeader(
    {required String title, required void Function()? onPressed}) {
  return Container(
    child: OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(side: BorderSide.none),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.calendar_month_outlined,
            color: CommonConsts.prkColor,
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            title,
            style: CommonConsts.TextStyle_Font01.copyWith(
                color: CommonConsts.prkColor),
          )
        ],
      ),
    ),
  );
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
