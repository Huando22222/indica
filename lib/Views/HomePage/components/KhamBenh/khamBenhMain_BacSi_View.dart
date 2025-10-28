import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/DatLich/datLich_BS_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/KeDon/danhSachDonThuoc_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/PhanHoi/phanHoi_BacSi.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/TraCuu/tracuuBS_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/XacNhan/xacNhanKetQua_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:intl/intl.dart';

class khamBenhMain_BacSi_View extends StatelessWidget {
  khamBenhMain_BacSi_View({Key? key}) : super(key: key);
  khamBenhController kbCtrl = Get.find();
  final findDate = true.obs;
  final SignIn_Controller sign = Get.find();
  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();

  final TextEditingController txtPtnname = TextEditingController();

  final TextEditingController txtDate = TextEditingController();

  final lstReg02 = [].obs;
  Future<bool> check_ExistExDoctor(String regserid) async {
    SignIn_Controller sign = Get.find();
    var res = await kbCtrl.Get_REG002ByRegserId(regserid: regserid);
    if (res.Succeeded) {
      var reg2 = CommonFunts.convertTolowerAllkeys(res.Data);
      if (reg2['exempid'] != null) {
        bool value = reg2['exempid'].toString() != sign.EMPID.toString();
        return value;
      }
    }
    return false;
  }

  Get_listReg002({bool reload = false}) async {
    if (!reload) CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);

    if (findDate.value) {
      String date = CommonFunts.convertDateString(txtDate.text);
      if (date != '') {
        var res = await kbCtrl.Get_ListREG002ByDateForDoctor(date: date);
        if (res.Succeeded) {
          lstReg02.value = CommonFunts.TolowerAllkeys(res.Data as List);
        }
      }
    } else {
      String ptnName = txtPtnname.text;
      if (ptnName != '') {
        var res = await kbCtrl.Get_ListREG002ByNameForDoctor(ptnName: ptnName);
        if (res.Succeeded) {
          lstReg02.value = CommonFunts.TolowerAllkeys(res.Data as List);
        }
      } else {
        messageBox.show_nackbar(
            message: 'Chưa nhập tên bệnh nhân cần tìm',
            iconwarning: TypeIconWarning.info);
      }
    }
    if (!reload) CommonConsts.showdismiss();

    FocusManager.instance.primaryFocus?.unfocus();
  }

  ReloadData() {
    BottomNav_Controller navCtrl = Get.find();
    Global_Controller gbl_c =
        Get.find(tag: CommonConsts.tag_MainGlobal_Controller);

    Timer.periodic(Duration(minutes: 1), (timer) async {
      if (navCtrl.tabIndex.value == 2) {
        if (!gbl_c.isDisconnectServer.value) {
          print('get list ho so kham benh');
          Get_listReg002(reload: true);
        }
      } else {
        print('cancel get list ho so kham benh');
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    txtDate.text = DateFormat('dd/MM/yyyy').format(DateTime.now()).toString();
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    Get_listReg002();
    ReloadData();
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
        child: GestureDetector(
          onTap: () {
            SystemChannels.textInput.invokeMethod('TextInput.hide');
          },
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
                      Expanded(
                        child: Center(
                          child: Text(
                            'Khám bệnh',
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: Colors.white, fontSize: 22),
                          ),
                        ),
                      ),
                      SizedBox(
                          width: 50,
                          child: InkWell(
                            onTap: () async {
                              findDate.value = true;
                              txtDate.text = DateFormat('dd/MM/yyyy')
                                  .format(DateTime.now())
                                  .toString();
                              CommonConsts.showWaitData(
                                  keyLang.a_68_Dang_tai_du_lieu.tr);
                              await Get_listReg002();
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
                  width: Get.width,
                  height: 55,
                  child: Center(
                    child: Container(
                      width: Get.width * 0.95,
                      height: 50,
                      decoration: CommonConsts.decorHeaderMenu,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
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
                                onPressed: () {
                                  Get.to(() => datLich_BS_View());
                                }),
                            SizedBox(
                              width: 5,
                            ),
                            buildButtonHeader(
                                icon: Icon(
                                  FontAwesomeIcons.searchengin,
                                  color: Colors.green,
                                ),
                                title: 'Tra cứu',
                                onPressed: () {
                                  Get.to(() => tracuBs_View());
                                }),
                            SizedBox(
                              width: 5,
                            ),
                            buildButtonHeader(
                                icon: Icon(
                                  FontAwesomeIcons.solidMessage,
                                  color: Colors.green,
                                ),
                                title: 'Phản hồi',
                                onPressed: () {
                                  Get.to(() => phanHoi_BacSi_View());
                                }),
                            buildButtonHeader(
                                icon: Icon(
                                  FontAwesomeIcons.signature,
                                  color: Colors.green,
                                ),
                                title: 'Xác nhận',
                                onPressed: () {
                                  Get.to(() => xacNhanKetQua_View());
                                }),
                          ],
                        ),
                      ),
                    ),
                  )),
              Padding(
                  padding: const EdgeInsets.only(top: 110),
                  child: Column(
                    children: [
                      Container(
                        height: 60,
                        child: Form(
                          key: frmKey,
                          child: _buildFindBA(context),
                        ),
                      ),
                      Expanded(child: _buildDanhSachKham(lstReg02))
                    ],
                  ))
            ])),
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

  Widget _buildFindBA(BuildContext context) {
    SignIn_Controller sign = Get.find();
    return Row(
      children: [
        Container(
          width: Get.width * 0.80,
          child: Row(
            children: [
              Obx(
                () => Visibility(
                  visible: !findDate.value,
                  child: _buildTextTenKhachHang(),
                ),
              ),
              Obx(
                () => Expanded(
                  child: Visibility(
                    visible: findDate.value,
                    child: Row(
                      children: [_buildTextNgayKham(context)],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Visibility(
          visible: sign.roles.contains(Roles.Guest)
              ? false
              : sign.roles.contains(Roles.Doctor)
                  ? true
                  : false,
          child: Container(
            width: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                    onPressed: () {
                      findDate.value = !findDate.value;
                    },
                    icon: Obx(
                      () => Icon(
                        findDate.value
                            ? FontAwesomeIcons.user
                            : FontAwesomeIcons.calendarCheck,
                        color: Colors.blue,
                        size: 25,
                      ),
                    )),
              ],
            ),
          ),
        )
      ],
    );
  }

  _buildTextNgayKham(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: Get.width * 0.75,
        child: Row(
          children: [
            Text(
              'Ngày khám',
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: CommonConsts.prkColor),
            ),
            SizedBox(
              width: 8,
            ),
            Expanded(
              child: Container(
                height: 40,
                decoration: CommonConsts.decirBorderTextField,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: TextFormField(
                      decoration: InputDecoration(
                        enabledBorder:
                            OutlineInputBorder(borderSide: BorderSide.none),
                        focusedBorder:
                            OutlineInputBorder(borderSide: BorderSide.none),
                      ),
                      controller: txtDate,
                      style: TextStyle(color: Colors.blue),
                      textAlign: TextAlign.center,
                      readOnly: true,
                      onTap: () {
                        showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(DateTime.now().year + 10))
                            .then((value) async {
                          if (value != null) {
                            // String date = CommonFunts.toDateTime(value,
                            //     formatDate: "yyyy-MM-dd");
                            txtDate.text = CommonFunts.toDateTime(value);
                            Get_listReg002();
                          }
                        });
                      }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildTextTenKhachHang() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: Get.width * 0.75,
        child: Row(
          children: [
            Text(
              'Khách hàng',
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: CommonConsts.prkColor),
            ),
            SizedBox(
              width: 8,
            ),
            Expanded(
              child: Container(
                height: 40,
                decoration: CommonConsts.decirBorderTextField,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextFormField(
                    controller: txtPtnname,
                    style: TextStyle(color: Colors.blue),
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      enabledBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      suffix: IconButton(
                        onPressed: () {
                          Get_listReg002();
                        },
                        icon: Icon(
                          FontAwesomeIcons.searchengin,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDanhSachKham(dynamic list) {
    return Obx(() => Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: ListView.builder(
              itemCount: lstReg02.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: ListTile(
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: SizedBox(
                                width: Get.width * 0.60,
                                child: Text(
                                  lstReg02[index]['sernamevn'],
                                  style: CommonConsts.TextStyle_Font01_Regular
                                      .copyWith(color: CommonConsts.prkColor),
                                ),
                              ),
                            ),
                            Spacer(),
                            Container(
                              width: 100,
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Visibility(
                                        visible:
                                            lstReg02[index]['grptype'] == 1,
                                        child: IconButton(
                                            onPressed: () {
                                              Get.to(
                                                  () => danhSachDonThoc_View(),
                                                  arguments: lstReg02[index]);
                                            },
                                            icon: Icon(
                                              FontAwesomeIcons.pills,
                                              color: Colors.green,
                                              size: 25,
                                            ))),
                                    Visibility(
                                        visible:
                                            lstReg02[index]['sersig'] != null,
                                        child: IconButton(
                                            onPressed: () async {
                                              messageBox.show_nackbar(
                                                  message:
                                                      'Dịch vụ đã có kết quả',
                                                  iconwarning:
                                                      TypeIconWarning.info);
                                              // if (lstReg02[index]["grptype"] == 0 ||
                                              //     lstReg02[index]["grptype"] == 1) {
                                              //   messageBox.default_YesNoAlert(
                                              //       title:
                                              //           keyLang.a_53_Thong_Bao.tr,
                                              //       Content: textTemplate(
                                              //           title:
                                              //               'Đã có kết quả, bạn muốn chỉnh sửa?'),
                                              //       YesClick: () async {
                                              //         bool exist =
                                              //             await check_ExistExDoctor(
                                              //                 lstReg02[index]
                                              //                     ['regserid']);
                                              //         if (exist) {
                                              //           messageBox.show_nackbar(
                                              //               message:
                                              //                   'Đã có người thực hiện dịch vụ này!');

                                              //           Get_listReg002();
                                              //         } else {
                                              //           Get.back();
                                              //           await Get.to(
                                              //               () => taoKetQua_View(),
                                              //               arguments:
                                              //                   lstReg02[index]);

                                              //           SystemChannels.textInput
                                              //               .invokeMethod(
                                              //                   'TextInput.hide');
                                              //         }
                                              //       },
                                              //       NoClick: () {
                                              //         Get.back();
                                              //       });
                                              // } else if (lstReg02[index]
                                              //         ["grptype"] ==
                                              //     2) {
                                              //   messageBox.show_nackbar(
                                              //       message:
                                              //           'Không tạo được trực tiếp kết quả xét nghiệm!');
                                              // } else if (lstReg02[index]
                                              //         ["grptype"] ==
                                              //     4) {
                                              //   messageBox.show_nackbar(
                                              //       message:
                                              //           'Không tạo được trực tiếp kết quả đông y!');
                                              // }
                                            },
                                            icon: Icon(
                                              FontAwesomeIcons.circleCheck,
                                              color: CommonConsts.prkColor,
                                              size: 25,
                                            ))),

                                    // Visibility(
                                    //     visible: lstReg02[index]
                                    //                 ['iseditreport'] ==
                                    //             true &&
                                    //         lstReg02[index]["grptype"] != 2 &&
                                    //         lstReg02[index]["grptype"] != 4,
                                    //     child: IconButton(
                                    //         onPressed: () async {
                                    //           if (lstReg02[index]["grptype"] ==
                                    //                   0 ||
                                    //               lstReg02[index]["grptype"] ==
                                    //                   1) {
                                    //             bool exist =
                                    //                 await check_ExistExDoctor(
                                    //                     lstReg02[index]
                                    //                         ['regserid']);
                                    //             if (exist) {
                                    //               messageBox.show_nackbar(
                                    //                   message:
                                    //                       'Đã có người thực hiện dịch vụ này!');

                                    //               Get_listReg002();
                                    //             } else {
                                    //               if (lstReg02[index]
                                    //                   ['isrightcreateresult']) {
                                    //                 await Get.to(
                                    //                     () => taoKetQua_View(),
                                    //                     arguments:
                                    //                         lstReg02[index]);
                                    //                 Get.back();
                                    //                 SystemChannels.textInput
                                    //                     .invokeMethod(
                                    //                         'TextInput.hide');
                                    //               } else {
                                    //                 messageBox.show_nackbar(
                                    //                     message:
                                    //                         'Chưa có quyền tạo kết quả cho dịch vụ này');
                                    //               }
                                    //             }
                                    //           } else if (lstReg02[index]
                                    //                   ["grptype"] ==
                                    //               2) {
                                    //             messageBox.show_nackbar(
                                    //                 message:
                                    //                     'Không tạo được trực tiếp kết quả xét nghiệm!');
                                    //           } else if (lstReg02[index]
                                    //                   ["grptype"] ==
                                    //               4) {
                                    //             messageBox.show_nackbar(
                                    //                 message:
                                    //                     'Không tạo được trực tiếp kết quả đông y!');
                                    //           }
                                    //         },
                                    //         icon: Icon(
                                    //           FontAwesomeIcons.marker,
                                    //           color: Colors.green,
                                    //           size: 25,
                                    //         )))
                                    // Icon(
                                    //   Icons.create_outlined,
                                    //   color: Colors.blue,
                                    // )
                                  ]),
                            ),
                          ]),
                          Text(
                            CommonFunts.toDateTime(lstReg02[index]['exdate']) +
                                ' - ' +
                                lstReg02[index]['regid']
                                    .toString()
                                    .substring(4) +
                                ' - ' +
                                lstReg02[index]['ptnname'],
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: Colors.blue),
                          ),
                        ],
                      ),
                      subtitle: Visibility(
                        visible: lstReg02[index]['exempname'] != null &&
                            lstReg02[index]['exempname'] != '',
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            children: [
                              textTemplate(
                                  title: "Người thực hiện: " +
                                      (lstReg02[index]['exempname'] ?? ''),
                                  fontsize: 12,
                                  color: Colors.green),
                            ],
                          ),
                        ),
                      )),
                );
              }),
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
                color: Color.fromARGB(255, 44, 145, 48)),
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
