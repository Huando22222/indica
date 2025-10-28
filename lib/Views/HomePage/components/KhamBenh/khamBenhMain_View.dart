import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Gmap/gmap_view.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/hosoBA_view.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/KeDon/chiTietDonThuoc_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/PhatDoDieuTri/phatDoDieuTri_View.dart';
import 'package:get/get.dart';

class khamBenhMain_view extends StatelessWidget {
  const khamBenhMain_view({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          final shouldPop = await onPressBack(context);
          return shouldPop ?? false;
        },
        child: Scaffold(
          body: Column(
            children: [
              SizedBox(
                  height: 50,
                  child: Container(
                    child: Center(
                        child: Text(
                      keyLang.a_40_Kham_benh.tr,
                      style: CommonConsts.TextStyle_Font01.copyWith(
                          color: Colors.white, fontSize: 22),
                    )),
                    decoration: CommonConsts.decorAppbar,
                  )),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 10, left: 10, right: 10, bottom: 10),
                  child: GridView(
                    padding: EdgeInsets.all(15),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 5,
                    ),
                    children: [
                      _buildItem(
                          onTap: () {
                            Get.to(() => hosoBA_view());
                          },
                          decor: CommonConsts.decorIconMain(),
                          title: keyLang.a_95_HoSo.tr,
                          index: 2),
                      _buildItem(
                          onTap: () {
                            Get.to(() => phatDoDieuTri_View());
                          },
                          decor: CommonConsts.decorIconMain(),
                          title: keyLang.a_46_Phat_do_dieu_tri.tr,
                          index: 3),
                      _buildItem(
                          onTap: () {
                            Get.to(() => chiTietDonThuoc_View());
                          },
                          decor: CommonConsts.decorIconMain(),
                          title: keyLang.a_96_DonThuoc.tr,
                          index: 4),
                      _buildItem(
                          onTap: () {
                            Get.to(() => gmap_View());
                          },
                          decor: CommonConsts.decorIconMain(),
                          title: keyLang.a_97_ChiDuong.tr,
                          index: 5),
                    ],
                  ),
                ),
              ),
            ],
          ),
          // bottomNavigationBar:
          //     BottomCurvedNavigation_HomePage(height: Get.height),
          // bottomNavigationBar: CustomNavigation_HomePage(
          //   height: Get.height,
          // ),
        ),
      ),
    );
  }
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
                      style:
                          CommonConsts.TextStyle_Font01.copyWith(fontSize: 16),
                    )),
                TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(keyLang.a_99_BoQua.tr,
                        style: CommonConsts.TextStyle_Font01.copyWith(
                            fontSize: 16))),
              ]));
}

class _buildItem extends StatelessWidget {
  final VoidCallback onTap;
  final BoxDecoration decor;
  final String title;
  final int index;
  final List<String> listImage = [
    AppImage.health,
    AppImage.bloodtest,
    AppImage.personList,
    AppImage.ListTreatment,
    AppImage.prescription,
    AppImage.gmap
  ];
  _buildItem(
      {required this.onTap,
      required this.decor,
      required this.title,
      required this.index,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
        splashColor: Colors.lightBlue,
        highlightColor: Colors.red,
        onTap: onTap,
        child: Container(
          decoration: decor,
          child: Center(child: _buildContent(title, index)),
        ));
  }

  Widget _buildContent(String tile, int index) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 20,
        ),
        Image.asset(
          listImage[index],
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          tile,
          style: CommonConsts.textofGridMenu,
        ),
      ],
    );
  }
}
