import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/LichHen/lichHenBS_view.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/LichLamViecBacSi/lichLamViecBacSi_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/Lienlac/lienlac_Bs_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/ThongTinBacSi/editSummaryDoctor_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/TuVan/nhomTuVan_View.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:zefyrka/zefyrka.dart';

class bacSiMain_BS_View extends StatefulWidget {
  bacSiMain_BS_View({Key? key}) : super(key: key);

  @override
  State<bacSiMain_BS_View> createState() => bacSiMain_BS_View_View_State();
}

class bacSiMain_BS_View_View_State extends State<bacSiMain_BS_View> {
  CommonFunts Utils = CommonFunts();
  final pkCtrl = Get.put(PhongKhamController());
  final SignIn_Controller sign = Get.find();
  var zefyctrler = ZefyrController().obs;
  var listSche = <dynamic>[].obs;
  final doctorName = "".obs;
  final listLichHen = [].obs;
  GetLichHen() async {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    var res = await ptCtrl.Get_Sche002byUserDoctor();
    if (res.Succeeded) {
      listLichHen.value = CommonFunts.TolowerAllkeys(res.Data);
    }
  }

  getInfoDoctor() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await pkCtrl.Get_InfoDoctor(username: sign.Username.value);
    if (res.Succeeded) {
      var summary = res.Data["summary"];
      if (summary != null) {
        NotusDocument doc = NotusDocument();
        doc.insert(0, summary);
        zefyctrler.value = ZefyrController(doc);
      }
      var res1 = await pkCtrl.Get_ListSche(pkCtrl, res.Data);
      listSche.value = res1;
      for (int i = 0; i < listSche.length; i++) {
        listSche[i] = pkCtrl.toDaySche(listSche[i]);
      }
      CommonConsts.showdismiss();
      return res.Data;
    }
    CommonConsts.showdismiss();
  }

  RefreshData() async {
    Global_Controller gbl_c =
        Get.find(tag: CommonConsts.tag_MainGlobal_Controller);
    BottomNav_Controller navCtrl = Get.find();
    Timer.periodic(Duration(minutes: 1), (timer) async {
      if (navCtrl.tabIndex.value == 1) {
        if (!gbl_c.isDisconnectServer.value) {
          GetLichHen();
        }
      } else {
        print('cancel get lich hẹn bác sĩ');
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Get.put(PhongKhamController());
    GetLichHen();
    RefreshData();
    if (sign.EMPID.value == '' || sign.EMPID.value == 'null') {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton(
                  style: CommonConsts.buttonOutlineStyle.copyWith(
                      backgroundColor: MaterialStateProperty.all(Colors.orange),
                      side: MaterialStateProperty.all(
                          BorderSide(width: 1.5, color: Colors.orange))),
                  onPressed: () {},
                  child: textTemplate(
                      title: "Kết nối tài khoản phòng khám",
                      color: Colors.white)),
            ],
          )
        ],
      );
    } else
      return SafeArea(
        child: WillPopScope(
          onWillPop: () async {
            final shouldPop = await onPressBack(context);
            return shouldPop ?? false;
          },
          child: Scaffold(
            body: Stack(
              children: [
                Container(
                  width: Get.width,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 25.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Center(
                            child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 50, right: 50),
                              child: Text(
                                'Trang chủ',
                                // sign.ClinicName.value,
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(
                                        color: Colors.white, fontSize: 18),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                            width: 50,
                            child: InkWell(
                              onTap: () async {
                                CommonConsts.showWaitData(
                                    keyLang.a_68_Dang_tai_du_lieu.tr);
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
                Positioned(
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
                          Obx(() => buildButtonHeader(
                              icon: Icon(
                                FontAwesomeIcons.listCheck,
                                color: Colors.green,
                              ),
                              listLichHenLenght: listLichHen.length,
                              title: 'Lịch hẹn',
                              onPressed: () async {
                                if (listLichHen.length > 0) {
                                  await Get.to(() => lichHenBS_View(),
                                      arguments: listLichHen);
                                  if (!Get.isRegistered<Patient_Controler>())
                                    Get.put(Patient_Controler());
                                  Patient_Controler ptCtrl = Get.find();
                                  var res =
                                      await ptCtrl.Get_Sche002byUserDoctor();
                                  if (res.Succeeded) {
                                    listLichHen.value =
                                        CommonFunts.TolowerAllkeys(res.Data);
                                  }
                                } else {
                                  messageBox.show_nackbar(
                                      message: 'Không có lịch hẹn!',
                                      iconwarning: TypeIconWarning.info);
                                }
                              },
                              index: 0)),
                          SizedBox(
                            width: 20,
                          ),
                          buildButtonHeader(
                              icon: Icon(
                                FontAwesomeIcons.personCircleQuestion,
                                color: Colors.green,
                              ),
                              listLichHenLenght: listLichHen.length,
                              title: 'Tư vấn',
                              onPressed: () {
                                Get.to(() => nhomTuVan_View());
                              },
                              index: 1),
                          // buildButtonHeader(
                          //     icon: Icon(
                          //       FontAwesomeIcons.addressBook,
                          //       color: Colors.green,
                          //     ),
                          //     listLichHenLenght: listLichHen.length,
                          //     title: 'Liên lạc',
                          //     onPressed: () {
                          //       Get.to(() => lienlac_Bs_View());
                          //     },
                          //     index: 1)
                        ],
                      ),
                      width: Get.width * 0.9,
                      height: 50,
                    )),
                Container(
                  height: Get.height,
                  padding: const EdgeInsets.only(bottom: 18, top: 120),
                  child: FutureBuilder(
                    future: getInfoDoctor(),
                    builder: (BuildContext context, AsyncSnapshot snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Text('');
                      } else if (snapshot.hasError) {
                        return Text('Err');
                      } else if (snapshot.hasData) {
                        if (snapshot.data != '') {
                          var summary = snapshot.data["summary"];
                          if (summary != null) {
                            NotusDocument doc = NotusDocument();
                            doc.insert(0, summary);
                            zefyctrler.value = ZefyrController(doc);
                          }
                        }
                        return Center(
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.only(top: 5),
                                height: Get.height * 0.23,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(3.0),
                                      child: SizedBox(
                                        width: 150,
                                        height: 150,
                                        child: ClipOval(
                                          child: (snapshot.data["emppic"] !=
                                                      '' &&
                                                  snapshot.data["emppic"] !=
                                                      null)
                                              ? Image.memory(
                                                  base64Decode(snapshot
                                                      .data["emppic"]
                                                      .toString()),
                                                )
                                              : Icon(
                                                  FontAwesomeIcons.userDoctor,
                                                  size: 80,
                                                  color: Colors.blue,
                                                ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'Lịch làm việc cá nhân:',
                                                style: CommonConsts
                                                        .TextStyle_Font01
                                                    .copyWith(
                                                        color: CommonConsts
                                                            .prkColor),
                                              ),
                                              IconButton(
                                                  onPressed: () async {
                                                    await Get.to(
                                                        lichLamViecBacSi_View());
                                                    getInfoDoctor();
                                                  },
                                                  icon: Icon(
                                                    FontAwesomeIcons.marker,
                                                    color:
                                                        CommonConsts.prkColor,
                                                  ))
                                            ],
                                          ),
                                          Expanded(
                                            child: Obx(() => Padding(
                                                  padding:
                                                      const EdgeInsets.all(3.0),
                                                  child: listSche.length <= 0
                                                      ? Text(
                                                          'Chưa tạo lịch làm việc',
                                                          style: CommonConsts
                                                                  .TextStyle_Font01
                                                              .copyWith(
                                                                  color: Colors
                                                                      .brown),
                                                        )
                                                      : GridView.builder(
                                                          itemCount:
                                                              listSche.length,
                                                          gridDelegate:
                                                              SliverGridDelegateWithFixedCrossAxisCount(
                                                                  crossAxisCount:
                                                                      3,
                                                                  childAspectRatio:
                                                                      1.5,
                                                                  mainAxisSpacing:
                                                                      2),
                                                          itemBuilder:
                                                              (context, index) {
                                                            return _buildLichLamViec(
                                                                data: listSche[
                                                                    index]);
                                                          }),
                                                )),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Expanded(
                                  child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 10, left: 10),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                              width: 150,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    snapshot.data["emptitle"]
                                                            .toString() +
                                                        ": ",
                                                    style: CommonConsts
                                                            .TextStyle_Font01
                                                        .copyWith(
                                                            color: Colors.green,
                                                            fontSize: 18),
                                                  ),
                                                ],
                                              )),
                                          Expanded(
                                              child: Text(
                                                  snapshot.data["empname"]
                                                      .toString(),
                                                  style: CommonConsts
                                                          .TextStyle_Font01
                                                      .copyWith(
                                                          color: Colors.blue,
                                                          fontSize: 18))),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 15,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Container(
                                              width: 150,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                      keyLang.a_92_Chuyenkhoa
                                                              .tr +
                                                          ' :',
                                                      style: CommonConsts
                                                              .TextStyle_Font01
                                                          .copyWith(
                                                              color:
                                                                  Colors.green,
                                                              fontSize: 18)),
                                                ],
                                              )),
                                          Expanded(
                                              child: Text(
                                                  snapshot.data["empqual"]
                                                      .toString(),
                                                  style: CommonConsts
                                                          .TextStyle_Font01
                                                      .copyWith(
                                                          color: Colors.blue,
                                                          fontSize: 18))),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 15,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Container(
                                              width: 150,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                      keyLang.a_93_ChungChiHanhNghe
                                                              .tr +
                                                          ' :',
                                                      style: CommonConsts
                                                              .TextStyle_Font01
                                                          .copyWith(
                                                              color:
                                                                  Colors.green,
                                                              fontSize: 18)),
                                                ],
                                              )),
                                          Expanded(
                                              child: Text(
                                                  snapshot.data["certificate"]
                                                      .toString(),
                                                  style: CommonConsts
                                                          .TextStyle_Font01
                                                      .copyWith(
                                                          color: Colors.blue,
                                                          fontSize: 18))),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: 200,
                                                  child: Text(
                                                      keyLang
                                                          .a_94_LyLichTrichNgang
                                                          .tr,
                                                      style: CommonConsts
                                                              .TextStyle_Font01
                                                          .copyWith(
                                                              color:
                                                                  Colors.green,
                                                              fontSize: 18)),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Visibility(
                                            visible:
                                                sign.roles.contains(Roles.Guest)
                                                    ? false
                                                    : true,
                                            child: SizedBox(
                                                width: 100,
                                                child: IconButton(
                                                  onPressed: () async {
                                                    await Get.to(
                                                        editSummaryDoctor_View(),
                                                        arguments:
                                                            snapshot.data);
                                                    getInfoDoctor();
                                                  },
                                                  icon: Icon(
                                                    FontAwesomeIcons.marker,
                                                    color:
                                                        CommonConsts.prkColor,
                                                    size: 28,
                                                  ),
                                                )),
                                          )
                                        ],
                                      ),
                                      Expanded(
                                          child: Obx(() => ZefyrEditor(
                                                controller: zefyctrler.value,
                                                readOnly: true,
                                              )))
                                    ],
                                  ),
                                ),
                              ))
                            ],
                          ),
                        );
                      } else
                        return Text('');
                    },
                  ),
                )
              ],
            ),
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

  Widget _buildLichLamViec({required dynamic data}) {
    return Padding(
      padding: const EdgeInsets.only(right: 5),
      child: Container(
        decoration: BoxDecoration(
          //color: Colors.blue.shade100,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(8)),
          border: Border.all(width: 1, color: Color.fromARGB(255, 45, 152, 49)),
        ),
        width: 75,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              data[0].toString().replaceAll(RegExp(r': '), ''),
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Color.fromARGB(255, 10, 146, 15), fontSize: 13),
            ),
            for (int i = 0; i < (data as List).length; i++)
              if (i > 0)
                Text(data[i],
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: Color.fromARGB(255, 62, 154, 65), fontSize: 9)),
          ],
        ),
      ),
    );
  }
}

class buildButtonHeader extends StatelessWidget {
  buildButtonHeader(
      {required this.title,
      required this.index,
      required this.onPressed,
      required this.listLichHenLenght,
      required this.icon,
      Key? key})
      : super(key: key);
  String title;
  int index;
  int listLichHenLenght;
  Icon icon;
  void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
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
            Row(
              children: [
                Text(
                  title,
                  style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                      color: Color.fromARGB(255, 44, 145, 48)),
                ),
                Text(
                  index == 0
                      ? (listLichHenLenght > 0
                          ? ("(" + listLichHenLenght.toString() + ")")
                          : '')
                      : '',
                  style: CommonConsts.TextStyle_Font01.copyWith(
                      color: Color.fromARGB(255, 151, 35, 27)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
