import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/LichLamViecBacSi/taoLichLamViec.dart';

import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';

import 'edit_LichLamViec.dart';

class lichLamViecBacSi_View extends StatelessWidget {
  lichLamViecBacSi_View({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isSing = Get.isRegistered<Calendar_Gbl>(tag: 'lichbacsi');
    if (!isSing)
      Get.lazyPut<Calendar_Gbl>(() => Calendar_Gbl(), tag: 'lichbacsi');
    var pkCltr = Get.put(PhongKhamController());
    var listSche = <List<dynamic>>[].obs;
    var listDayOff = <dynamic>[].obs;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          keyLang.a_50_Lich_Lam_Viec.tr,
          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
              color: Colors.white, fontSize: 22),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CommonConsts.decorAppbar,
        ),
      ),
      body: Column(
        children: <Widget>[
          _buildText_NgayLamViec(pkCltr, listSche),
          Container(
            height: Get.height * 0.5,
            child: FutureBuilder(
              future: pkCltr.Get_ListSche(pkCltr, Get.arguments),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  // return Center(
                  //     child: const CircularProgressIndicator.adaptive());
                  return Text('');
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Error'),
                  );
                } else {
                  listSche.value = (snapshot.data as List<List<dynamic>>);
                  return Obx(() => ListView.builder(
                      itemCount: listSche.length,
                      itemBuilder: (BuildContext context, int index) {
                        List<String> day = pkCltr.toDaySche(listSche[index]);
                        return _buildNgayLamViec(listSche, day, index, pkCltr);
                      }));
                }
              },
            ),
          ),
          _buildText_NgayNghi(context, pkCltr, listDayOff),
          Expanded(
            child: FutureBuilder(
              future: pkCltr.Get_lstDayOff(Get.arguments),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  // return Center(
                  //     child: const CircularProgressIndicator.adaptive());
                  return Text('');
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Error'),
                  );
                } else {
                  listDayOff.value = (snapshot.data as List<dynamic>);
                  return Obx(() => ListView.builder(
                      itemCount: listDayOff.length,
                      itemBuilder: (BuildContext context, int index) {
                        print(listDayOff[index]["dayoff"]);
                        String day =
                            pkCltr.toDateTime(listDayOff[index]["dayoff"]);
                        return _buildNgayNghi(listDayOff, day, index, pkCltr);
                      }));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Row _buildText_NgayNghi(
      BuildContext context, PhongKhamController pkCtrl, RxList lstDayOff) {
    SignIn_Controller sign = Get.find();
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.0),
          child: Text(
            keyLang.a_74_Ngay_nghi.tr,
            style: CommonConsts.TextStyle_Font01.copyWith(
                color: Colors.green, fontSize: 20),
          ),
        ),
        Spacer(),
        Visibility(
          visible: sign.roles.contains(Roles.Guest)
              ? false
              : sign.roles.contains(Roles.Doctor)
                  ? true
                  : false,
          child: Padding(
              padding: EdgeInsets.only(right: 20),
              child: IconButton(
                  onPressed: () {
                    showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(DateTime.now().year + 10))
                        .then((value) async {
                      if (value != null) {
                        bool valDate = value.isBefore(DateTime.now());
                        if (valDate) {
                          messageBox.show_nackbar(
                              message: 'Ngày nghỉ phải lớn hơn ngày hiện tại');
                          lstDayOff.value = await pkCtrl.Get_lstDayOff("");
                        } else {
                          String date = pkCtrl.toDateTime(value,
                              formatDate: "yyyy-MM-dd");
                          CommonConsts.showWaitData(
                              keyLang.a_71_Cap_nhat_du_lieu.tr);
                          var result = await pkCtrl.Insert_DayOff(date, "");
                          if (result.Succeeded) {
                            CommonConsts.showdismiss();
                            messageBox.show_nackbar(
                                message: keyLang.a_64_cap_nhat_thanh_cong.tr,
                                iconwarning: TypeIconWarning.info);
                            lstDayOff.value = await pkCtrl.Get_lstDayOff("");
                          } else {
                            CommonConsts.showdismiss();
                          }
                        }
                      }
                    });
                  },
                  icon: Icon(
                    Icons.add_task,
                    color: Colors.blue,
                  ))),
        )
      ],
    );
  }

  Row _buildText_NgayLamViec(PhongKhamController pkCtrl, RxList lstData) {
    SignIn_Controller sign = Get.find();
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.0),
          child: Text(
            keyLang.a_73_Ngay_lam_viec.tr,
            style: CommonConsts.TextStyle_Font01.copyWith(
                color: Colors.green, fontSize: 20),
          ),
        ),
        Spacer(),
        Visibility(
          visible: sign.roles.contains(Roles.Guest)
              ? false
              : sign.roles.contains(Roles.Doctor)
                  ? true
                  : false,
          child: Padding(
              padding: EdgeInsets.only(right: 10),
              child: IconButton(
                onPressed: () async {
                  await Get.to(taoLichLamViec());
                  lstData.value =
                      await pkCtrl.Get_ListSche(pkCtrl, Get.arguments);
                },
                icon: Icon(Icons.add_task),
                color: Colors.blue,
              )),
        )
      ],
    );
  }

  Container _buildNgayLamViec(RxList<dynamic> lstData, List<String> text,
      int index, PhongKhamController pkCtrl) {
    SignIn_Controller sign = Get.find();
    return Container(
      height: 50,
      width: Get.width * 70,
      decoration: CommonConsts.decorItemList(),
      child: ListTile(
          title: Row(
            children: [
              Container(
                width: 90,
                //color: Colors.blue,
                child: Text(text[0],
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: Colors.green, fontSize: 16)),
              ),
              Text(text[1],
                  style: CommonConsts.TextStyle_Font01.copyWith(
                      color: Colors.blue, fontSize: 16)),
            ],
          ),
          trailing: sign.roles.contains(Roles.Guest)
              ? Container(
                  width: 100,
                )
              : sign.roles.contains(Roles.Doctor)
                  ? Container(
                      width: 100,
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () async {
                              List<dynamic> list = lstData[index];

                              await Get.to(Edit_LichLamViec(), arguments: list);
                              lstData.value = await pkCtrl.Get_ListSche(
                                  pkCtrl, Get.arguments);
                            },
                            icon: Icon(
                              Icons.edit_calendar_outlined,
                              color: Colors.blue,
                            ),
                          ),
                          Spacer(),
                          IconButton(
                              onPressed: () {
                                messageBox.default_YesNoAlert(
                                    title: keyLang.a_53_Thong_Bao.tr,
                                    Content: Text(keyLang.a_87_Ban_muon_xoa.tr),
                                    YesClick: () async {
                                      CommonConsts.showWaitData(
                                          keyLang.a_88_Dang_xoa_du_lieu.tr);
                                      var res = await pkCtrl.Delete_ScheByDay(
                                          lstData[index][0]["day"]);
                                      if (res.Succeeded) {
                                        lstData.remove(lstData[index]);
                                        CommonConsts.showdismiss();
                                        Get.back();
                                        messageBox.show_nackbar(
                                            message: 'Xóa thành công',
                                            iconwarning: TypeIconWarning.info);
                                      } else {
                                        CommonConsts.showdismiss();
                                        Get.back();
                                        messageBox.show_nackbar(
                                            message: 'Xóa không thành công',
                                            iconwarning: TypeIconWarning.info);
                                      }
                                    },
                                    NoClick: () {
                                      Get.back();
                                    });
                              },
                              icon: Icon(
                                Icons.remove_circle_outline_outlined,
                                color: Colors.red,
                              )),
                        ],
                      ),
                    )
                  : Container(
                      width: 100,
                    )),
    );
  }

  Container _buildNgayNghi(
      RxList lstDayOff, String text, int index, PhongKhamController pkCtrl) {
    SignIn_Controller sign = Get.find();
    return Container(
      height: 50,
      width: Get.width * 70,
      decoration: CommonConsts.decorItemList(),
      child: ListTile(
        title: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 90,
                  ),
                  Text(text,
                      style: CommonConsts.TextStyle_Font01.copyWith(
                          color: Colors.blue, fontSize: 16)),
                ],
              ),
            ),
            Visibility(
              visible: sign.roles.contains(Roles.Guest)
                  ? false
                  : sign.roles.contains(Roles.Doctor)
                      ? true
                      : false,
              child: SizedBox(
                width: 50,
                child: Center(
                  child: IconButton(
                    onPressed: () {
                      messageBox.default_YesNoAlert(
                          title: keyLang.a_53_Thong_Bao.tr,
                          Content: Text(keyLang.a_87_Ban_muon_xoa.tr),
                          YesClick: () async {
                            CommonConsts.showWaitData(
                                keyLang.a_88_Dang_xoa_du_lieu.tr);
                            var result = await pkCtrl.Delete_ScheById(
                                lstDayOff[index]["id"]);

                            lstDayOff.remove(lstDayOff[index]);

                            if (result.Succeeded) {
                              CommonConsts.showdismiss();
                              Get.back();
                              messageBox.show_nackbar(
                                  message: 'Xóa thành công',
                                  iconwarning: TypeIconWarning.info);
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
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
