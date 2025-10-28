import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/LichLamViecPhongKham/Edit_PhongKham_LichLamViec.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/LichLamViecPhongKham/taoLichLamViec_PhongKham_View.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';

class lichLamViecPhongKham_View extends StatelessWidget {
  lichLamViecPhongKham_View({Key? key}) : super(key: key);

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
          style: CommonConsts.TextStyle_Font01.copyWith(
              color: Colors.white, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(1.0),
            child: _buildText_NgayLamViec(pkCltr, listSche),
          ),
          Container(
            height: Get.height * 0.6,
            child: FutureBuilder(
              future: pkCltr.Get_ListScheClinic(pkCltr),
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
                        return Padding(
                          padding: const EdgeInsets.all(2.0),
                          child:
                              _buildNgayLamViec(listSche, day, index, pkCltr),
                        );
                      }));
                }
              },
            ),
          ),
          _buildText_NgayNghi(context, pkCltr, listDayOff),
          Expanded(
            child: FutureBuilder(
              future: pkCltr.Get_lstDayOffClinic(""),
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
                        String day =
                            pkCltr.toDateTime(listDayOff[index]["dayoff"]);
                        return Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: _buildNgayNghi(listDayOff, day, index, pkCltr),
                        );
                      }));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Container _buildText_NgayNghi(
      BuildContext context, PhongKhamController pkCtrl, RxList lstDayOff) {
    SignIn_Controller sign = Get.find();
    return Container(
      decoration: CommonConsts.decorIconMain(),
      child: Row(
        children: [
          Container(
            width: Get.width * 0.8,
            padding: EdgeInsets.all(8.0),
            child: Text(
              keyLang.a_74_Ngay_nghi.tr,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.green, fontSize: 18),
            ),
          ),
          Spacer(),
          Visibility(
            visible: sign.roles.contains(Roles.Guest)
                ? false
                : sign.roles.contains(Roles.Admin)
                    ? true
                    : false,
            child: Padding(
                padding: EdgeInsets.only(right: 3),
                child: IconButton(
                    onPressed: () {
                      showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(DateTime.now().year + 10))
                          .then((value) async {
                        if (value != null) {
                          bool isVal = !value.isBefore(DateTime.now());
                          if (!isVal) {
                            CommonConsts.showdismiss();
                            messageBox.show_nackbar(
                                message:
                                    'Ngày nghỉ phải lớn hơn ngày hiện tại');
                          } else {
                            String date = pkCtrl.toDateTime(value,
                                formatDate: "yyyy-MM-dd");
                            var result =
                                await pkCtrl.Insert_DayOffClinic(date, "");
                            if (result.Succeeded) {
                              CommonConsts.showdismiss();
                              messageBox.show_nackbar(
                                  message: keyLang.a_64_cap_nhat_thanh_cong.tr,
                                  iconwarning: TypeIconWarning.info);
                              lstDayOff.value =
                                  await pkCtrl.Get_lstDayOffClinic("");
                            } else
                              CommonConsts.showdismiss();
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
      ),
    );
  }

  Container _buildText_NgayLamViec(PhongKhamController pkCtrl, RxList lstData) {
    SignIn_Controller sign = Get.find();
    return Container(
      decoration: CommonConsts.decorIconMain(),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.0),
            child: Text(
              keyLang.a_73_Ngay_lam_viec.tr,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.green, fontSize: 18),
            ),
          ),
          Spacer(),
          Visibility(
            visible: sign.roles.contains(Roles.Admin)
                ? true
                : (sign.roles.contains(Roles.Guest)
                    ? false
                    : sign.roles.contains(Roles.Doctor)
                        ? true
                        : false),
            child: Padding(
                padding: EdgeInsets.only(right: 6),
                child: IconButton(
                  onPressed: () async {
                    await Get.to(() => taoLichLamViec_PhongKham_View());
                    lstData.value = await pkCtrl.Get_ListScheClinic(pkCtrl);
                  },
                  icon: Icon(Icons.add_task),
                  color: Colors.blue,
                )),
          )
        ],
      ),
    );
  }

  Column _buildNgayLamViec(RxList<dynamic> lstData, List<String> text,
      int index, PhongKhamController pkCtrl) {
    SignIn_Controller sign = Get.find();
    return Column(
      children: [
        Container(
          height: 60,
          width: Get.width * 70,
          decoration: CommonConsts.decorItemList(),
          //color: index % 2 == 0 ? Colors.yellow.shade100 : Colors.green.shade100,
          child: ListTile(
            title: Row(
              children: [
                Container(
                  padding: EdgeInsets.only(right: 5),
                  width: 90,
                  child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(text[0],
                            style: CommonConsts.TextStyle_Font01.copyWith(
                                color: Colors.green)),
                      ]),
                ),
                Text(text[1],
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: Colors.blue)),
              ],
            ),
            trailing: sign.roles.contains(Roles.Guest)
                ? Container(
                    width: 100,
                  )
                : sign.roles.contains(Roles.Admin)
                    ? Container(
                        width: 100,
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () async {
                                List<dynamic> list = lstData[index];

                                await Get.to(() => Edit_PhongKham_LichLamViec(),
                                    arguments: list);
                                lstData.value =
                                    await pkCtrl.Get_ListScheClinic(pkCtrl);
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
                                      var result =
                                          await pkCtrl.Delete_ScheClinicByDay(
                                              lstData[index][0]["day"]);
                                      lstData.remove(lstData[index]);
                                      print(result);
                                      Get.back();
                                      messageBox.show_nackbar(
                                          message: keyLang
                                              .a_64_cap_nhat_thanh_cong.tr,
                                          iconwarning: TypeIconWarning.info);
                                    },
                                    NoClick: () {
                                      Get.back();
                                    });
                              },
                              icon: Icon(
                                Icons.remove_circle_outline_outlined,
                                color: Colors.red,
                              ),
                            )
                          ],
                        ),
                      )
                    : Container(
                        width: 100,
                      ),
          ),
        ),
        SizedBox(
          height: 3,
        )
      ],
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
                  Padding(
                    padding: const EdgeInsets.only(left: 80),
                    child: Text(text,
                        style: CommonConsts.TextStyle_Font01.copyWith(
                            color: Colors.blue)),
                  ),
                ],
              ),
            ),
            Visibility(
              visible: (sign.roles.contains(Roles.Guest) ||
                          sign.roles.contains(Roles.Partner)) ||
                      !sign.roles.isNotEmpty
                  ? false
                  : true,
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
                            var result = await pkCtrl.Delete_ScheClinicById(
                                lstDayOff[index]["id"]);

                            if (result.Succeeded) {
                              lstDayOff.remove(lstDayOff[index]);
                              CommonConsts.showdismiss();
                              Get.back();
                              messageBox.show_nackbar(
                                  message: 'Xóa thành công',
                                  iconwarning: TypeIconWarning.info);
                            } else
                              CommonConsts.showdismiss();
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
