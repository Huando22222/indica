import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiController.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/DatLich/datLich_View.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:zefyrka/zefyrka.dart';

class bacSiMain_benhNhan_View extends StatefulWidget {
  bacSiMain_benhNhan_View({Key? key}) : super(key: key);

  @override
  State<bacSiMain_benhNhan_View> createState() => _danhSachTinBacSi_ViewState();
}

class _danhSachTinBacSi_ViewState extends State<bacSiMain_benhNhan_View> {
  CommonFunts Utils = CommonFunts();
  final zefyctrler = ZefyrController().obs;
  var listDoctor = <dynamic>[].obs;
  var listSche = <dynamic>[].obs;
  final storage = GetStorage();
  var physicalPixelWidth = 0.0;

  var selectIndex = 0.obs;
  bacSiContrller bsCltr = Get.put(bacSiContrller());

  GetListDoctor() async {
    final _DCOMID_main = storage.read('DCOMID_main');
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = _DCOMID_main['DCOM_type'] == "FOMES_S"
        ? await bsCltr.Get_ListDoctor_PhongMach()
        : await bsCltr.Get_ListDoctor();
    if (res.Succeeded) {
      listDoctor.value = (res.Data as List)
          .map((e) => CommonFunts.convertTolowerAllkeys(e))
          .toList();
      if (listDoctor.length > 0) {
        var summary = listDoctor[selectIndex.value]["summary"];
        NotusDocument doc = NotusDocument();
        doc.insert(0, summary ?? '');
        zefyctrler.value = ZefyrController(doc);
        if (!Get.isRegistered<PhongKhamController>()) {
          Get.put(PhongKhamController());
        }
        PhongKhamController pkCltr = Get.find();
        var res =
            await pkCltr.Get_ListSche(pkCltr, listDoctor[selectIndex.value]);
        listSche.value = res;
        for (int i = 0; i < listSche.length; i++) {
          listSche[i] = pkCltr.toDaySche(listSche[i]);
        }
      }
    }
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context);
    physicalPixelWidth = (mediaQuery.size.width * mediaQuery.devicePixelRatio);
    return SafeArea(
        child: WillPopScope(
      onWillPop: () async {
        final shouldPop = await onPressBack(context);
        return shouldPop ?? false;
      },
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Lịch làm việc bác sĩ'),
        body: SizedBox(
          height:
              physicalPixelWidth <= 600 ? Get.height * 0.7 : Get.height * 0.8,
          child: Column(
            children: [
              Flexible(flex: 4, child: Obx(() => _buildInfoDoctor())),
              Flexible(
                flex: 1,
                child: Container(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: CommonConsts.decorIconMain(),
                        child: FutureBuilder(
                            future: GetListDoctor(),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return Center(
                                    child: const CircularProgressIndicator
                                        .adaptive());
                              } else if (snapshot.hasError) {
                                return Center(
                                  child: Text('Error'),
                                );
                              } else {
                                return Obx(() => Row(
                                      children: [
                                        ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          shrinkWrap: true,
                                          itemCount: listDoctor.length,
                                          itemBuilder: (context, index) {
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 8.0),
                                              child: _buildItemLstViewBSSmall(
                                                  data: listDoctor[index],
                                                  onTap: () async {
                                                    selectIndex.value = index;
                                                    var summary =
                                                        listDoctor[index]
                                                            ["summary"];
                                                    NotusDocument doc =
                                                        NotusDocument();
                                                    doc.insert(
                                                        0, summary ?? '');
                                                    zefyctrler.value =
                                                        ZefyrController(doc);
                                                    PhongKhamController pkCltr =
                                                        Get.find();
                                                    listSche.value = [];
                                                    var res = await pkCltr
                                                        .Get_ListSche(pkCltr,
                                                            listDoctor[index]);
                                                    listSche.value = res;
                                                    for (int i = 0;
                                                        i < listSche.length;
                                                        i++) {
                                                      listSche[i] =
                                                          pkCltr.toDaySche(
                                                              listSche[i]);
                                                    }
                                                  }),
                                            );
                                          },
                                        ),
                                      ],
                                    ));
                              }
                            })),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ));
  }

  Widget _buildInfoDoctor() {
    if (listDoctor.length > 0) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Container(
          width: Get.width,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Flexible(
                    flex: physicalPixelWidth <= 600 ? 2 : 1,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _buildImageBs(),
                        Container(
                          padding: const EdgeInsets.only(left: 10),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Visibility(
                                  visible: listSche.length > 0,
                                  child: Container(
                                      decoration: CommonConsts
                                          .decorPanelGroupKhamBenh(),
                                      padding: const EdgeInsets.all(3),
                                      height: 60,
                                      width: Get.width - 140,
                                      child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: listSche.length,
                                          itemBuilder: ((context, index) {
                                            return _buildLichLamViec(
                                                data: listSche[index]);
                                          }))),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                      side: BorderSide.none),
                                  onPressed: () {
                                    SignIn_Controller sign = Get.find();
                                    if (sign.Username.value != '') {
                                      Get.to(() => datLich_View(),
                                          arguments:
                                              listDoctor[selectIndex.value]);
                                    } else {
                                      Get.offAllNamed(CusRouteName.dangNhap);
                                    }
                                  },
                                  child: Column(
                                    children: [
                                      SizedBox(
                                          width: 30,
                                          height: 30,
                                          child: Icon(
                                            FontAwesomeIcons.calendarPlus,
                                            size: 30,
                                            color: Colors.green,
                                          )),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Text(
                                        'Đặt hẹn',
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: Color.fromARGB(
                                                    255, 44, 145, 48)),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  Flexible(
                    flex: 3,
                    child: Container(
                      child: Column(
                        children: [
                          Visibility(
                            visible: physicalPixelWidth <= 600 ? false : true,
                            child: SizedBox(
                              height: 15,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                listDoctor[selectIndex.value]["emptitle"] ==
                                        null
                                    ? ''
                                    : listDoctor[selectIndex.value]
                                            ["emptitle"] +
                                        ": ",
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(
                                        fontSize: 20,
                                        color: Colors.blue,
                                        fontStyle: FontStyle.italic),
                              ),
                              Text(
                                listDoctor[selectIndex.value]["empname"],
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(fontSize: 20, color: Colors.blue),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              Text(
                                keyLang.a_94_LyLichTrichNgang.tr,
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(
                                        color: Colors.blue,
                                        fontSize: 20,
                                        fontStyle: FontStyle.italic),
                              )
                            ],
                          ),
                          Container(
                            child: Obx(() => ZefyrEditor(
                                  controller: zefyctrler.value,
                                  readOnly: true,
                                )),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } else
      return Container();
  }

  Container _buildImageBs() {
    return Container(
      decoration: CommonConsts.decorPanelGroupKhamBenh(),
      child: listDoctor[selectIndex.value]["emppic"] == null
          ? Image.asset(
              AppImage.logoFomes,
              width: 100,
              height: 120,
            )
          : SizedBox(
              width: 100,
              child: Utils.imageFromBase64String(
                  listDoctor[selectIndex.value]["emppic"].toString(),
                  fit: BoxFit.fill),
            ),
    );
  }

  Widget _buildItemLstViewBSSmall(
      {required Map<String, dynamic> data, required Function()? onTap}) {
    var mediaQuery = MediaQuery.of(context);
    var physicalPixelWidth =
        mediaQuery.size.width * mediaQuery.devicePixelRatio;
    var physicalPixelHeight =
        mediaQuery.size.height * mediaQuery.devicePixelRatio;
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: physicalPixelWidth <= 1080 ? 28 : 35,
            child: data["emppic"] == null
                ? Image.asset(
                    AppImage.logoFomes,
                    width: physicalPixelWidth <= 1080 ? 53 : 80,
                    height: physicalPixelWidth <= 1080 ? 53 : 80,
                  )
                : SizedBox(
                    width: physicalPixelWidth <= 1080 ? 53 : 80,
                    height: physicalPixelWidth <= 1080 ? 53 : 80,
                    child: ClipOval(
                        child: data["emppic"] != ''
                            ? Utils.imageFromBase64String(
                                data["emppic"].toString(),
                                fit: BoxFit.fill)
                            : Icon(
                                FontAwesomeIcons.userDoctor,
                                size: 80,
                                color: Colors.blue,
                              )),
                  ),
          ),
          SizedBox(
            height: physicalPixelWidth <= 600 ? 5 : 10,
          ),
          Row(
            children: [
              Text(
                data["empname"],
                style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                    color: Color.fromARGB(255, 20, 105, 174), fontSize: 12),
                softWrap: false,
                overflow: TextOverflow.fade,
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildLichLamViec({required dynamic data}) {
    return Padding(
      padding: const EdgeInsets.only(right: 5),
      child: Container(
        decoration: BoxDecoration(
          //color: Colors.blue,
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
                        color: Color.fromARGB(255, 62, 154, 65), fontSize: 11)),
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
