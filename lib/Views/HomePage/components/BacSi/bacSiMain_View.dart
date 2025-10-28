import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/ThongTinBacSi/danhSachTinBacSi_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/ThongTinBacSi/thongTinBacSi_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/TuVan/nhomTuVan_View.dart';

import 'package:get/get.dart';

class bacSiMain_View extends StatelessWidget {
  bacSiMain_View({Key? key}) : super(key: key);
  final SignIn_Controller sign = Get.find();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () {
          final shouldPop = onPressBack(context);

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
                      keyLang.a_89_Bac_si.tr,
                      style: CommonConsts.textStyle_01
                          .copyWith(color: Colors.white),
                    )),
                    decoration: CommonConsts.decorAppbar,
                  )),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 30, left: 10, right: 10, bottom: 10),
                  child: GridView(
                    padding: EdgeInsets.all(10),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    children: [
                      _buildItem(
                        onTap: () {
                          sign.roles.contains(Roles.Doctor)
                              ? Get.to(thongTinBacSi_View())
                              : Get.to(() => danhSachTinBacSi_View());
                        },
                        decor: CommonConsts.decorIconMain(),
                        title: keyLang.a_89_Bac_si.tr,
                        index: 0,
                      ),
                      _buildItem(
                          onTap: () {
                            sign.roles.contains(Roles.Doctor)
                                ? Get.toNamed(CusRouteName.lichLamViecBacSi)
                                : Get.to(() => danhSachTinBacSi_View(),
                                    arguments: 'lichBS');

                            //Get.toNamed(CusRouteName.datHenBacSi);
                          },
                          decor: CommonConsts.decorIconMain(),
                          title: keyLang.a_50_Lich_Lam_Viec.tr,
                          index: 1),
                      _buildItem(
                          onTap: () {
                            Get.to(() => nhomTuVan_View());
                          },
                          decor: CommonConsts.decorIconMain(),
                          title: keyLang.a_90_Tu_van.tr,
                          index: 2),
                    ],
                  ),
                ),
              ),
            ],
          ),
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
    AppImage.Doctor,
    AppImage.Calender,
    AppImage.Assistant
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
