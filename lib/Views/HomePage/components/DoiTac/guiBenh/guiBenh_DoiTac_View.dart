import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/DoiTac/guiBenh/datLich_doiTac_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/DoiTac/guiBenh/dichVuKetQua_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class guiBenh_DoiTac_View extends StatelessWidget {
  guiBenh_DoiTac_View({Key? key}) : super(key: key);
  final findDate = true.obs;
  final lstBenhNhan = [].obs;
  final TextEditingController txtPtnname = TextEditingController();
  final TextEditingController txtDate = TextEditingController();
  final focusTextKH = FocusNode();
  final khamBenhController kbctrl = Get.find();
  getListPatient() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (findDate.value) {
      String date = CommonFunts.convertDateString(txtDate.text);
      var res = await kbctrl.Get_Sche_HirByDate(exdate: date);
      if (res.Succeeded) {
        lstBenhNhan.value = CommonFunts.TolowerAllkeys(res.Data as List);
        for (var item in lstBenhNhan) {
          if (item['lstsche003_dvl'] is List) {
            item = CommonFunts.convertTolowerAllkeys(item);
          }
          if (item['lstsche003_dvxn'] is List) {
            item = CommonFunts.convertTolowerAllkeys(item);
          }
        }
      }
    } else {
      String ptnName = txtPtnname.text;
      if (ptnName != '') {
        var res = await kbctrl.Get_Sche_HirByByPtnName(ptnname: ptnName);
        if (res.Succeeded) {
          lstBenhNhan.value = CommonFunts.TolowerAllkeys(res.Data as List);
          for (var item in lstBenhNhan) {
            if (item['lstsche003_dvl'] is List) {
              item = CommonFunts.convertTolowerAllkeys(item);
            }
            if (item['lstsche003_dvxn'] is List) {
              item = CommonFunts.convertTolowerAllkeys(item);
            }
          }
        }
      } else {
        messageBox.show_nackbar(
            message: 'Chưa nhập tên cần tìm',
            iconwarning: TypeIconWarning.info);
      }
    }
    FocusManager.instance.primaryFocus!.unfocus();
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    txtDate.text = DateFormat('dd/MM/yyyy').format(DateTime.now()).toString();
    getListPatient();
    return SafeArea(
      child: Scaffold(
          appBar:
              CommonConsts.appBarTemplate(title: 'Danh sách gửi bệnh', action: [
            IconButton(
                onPressed: () async {
                  await Get.to(() => datLich_doiTac_View());
                  await getListPatient();
                },
                icon: Icon(FontAwesomeIcons.calendarPlus)),
            IconButton(
                onPressed: () async {
                  await getListPatient();
                },
                icon: Icon(
                  FontAwesomeIcons.clockRotateLeft,
                  color: Colors.white,
                ))
          ]),
          body: Column(
            children: [
              Container(height: 60, child: _buildFindBA(context)),
              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                  child: Obx(() => ListView.builder(
                      itemCount: lstBenhNhan.length,
                      itemBuilder: (context, index) {
                        var item = lstBenhNhan[index];
                        String textHeader = item["ptnname"] +
                            (item["ptnsex"] == null
                                ? ''
                                : (' - ' + item["ptnsex"])) +
                            '' +
                            (item["ptnage"] == null
                                ? ''
                                : (' - ' + (item["ptnage"] ?? '' + ' tuổi')));
                        String ngayDK = 'Ngày ' +
                            CommonFunts.toDateTime(item['created_at'],
                                formatDate: 'dd/MM/yyy');
                        String trangthai = 'Trạng thái: ' +
                            ((item['regid'] == null)
                                ? 'Chờ đăng ký'
                                : 'Đã đăng ký');
                        String tong = '0';
                        String hoanThanh = '0';
                        String chuaHoanThanh = '0';
                        int tongDVL = 0;
                        int hoanThanhDVL = 0;
                        int chuaHoanThanhDVL = 0;
                        if (item['lstsche003_dvl'] != null) {
                          var report = (item['lstsche003_dvl'] as List)
                              .where((el) => el['isReport'] == true);
                          tongDVL = (item['lstsche003_dvl'] as List).length;
                          hoanThanhDVL = report.length;
                          chuaHoanThanhDVL =
                              ((item['lstsche003_dvl'] as List).length -
                                  report.length);
                        }
                        int tongDV_XN = 0;
                        int hoanThanh_XN = 0;
                        int chuaHoanThanh_XN = 0;
                        if (item['lstsche003_dvxn'] != null) {
                          if ((item['lstsche003_dvxn'] as List).length > 0) {
                            var report = (item['lstsche003_dvxn'] as List)
                                .where((el) => el['isReport'] == true);
                            tongDV_XN = (item['lstsche003_dvxn'] as List)[0]
                                ['totaL_SERVICE'];
                            hoanThanh_XN = report.length > 0 ? tongDV_XN : 0;
                            chuaHoanThanh_XN =
                                report.length > 0 ? 0 : tongDV_XN;
                          }
                        }
                        tong = (tongDVL + tongDV_XN).toString();
                        hoanThanh = (hoanThanhDVL + hoanThanh_XN).toString();
                        chuaHoanThanh =
                            (chuaHoanThanhDVL + chuaHoanThanh_XN).toString();
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          height: tong != '0' ? 130 : Get.height * 0.13,
                          decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              border: Border.all(
                                  width: 1.0,
                                  color: Color.fromARGB(255, 42, 145, 230)),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(6.0))),
                          child: Column(
                            children: [
                              Container(
                                height: 45,
                                decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 106, 145, 244),
                                    shape: BoxShape.rectangle,
                                    border: Border.all(
                                        width: 1.0,
                                        color:
                                            Color.fromARGB(255, 42, 145, 230)),
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(6.0),
                                        topRight: Radius.circular(6.0))),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 5,
                                        ),
                                        (tong == hoanThanh &&
                                                !trangthai
                                                    .contains('Chờ đăng ký'))
                                            ? Icon(
                                                FontAwesomeIcons.circleCheck,
                                                color: Color.fromARGB(
                                                    255, 169, 244, 186),
                                                size: 20,
                                              )
                                            : Icon(
                                                FontAwesomeIcons
                                                    .circleExclamation,
                                                color: Color.fromARGB(
                                                    255, 254, 251, 194),
                                                size: 20,
                                              ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Expanded(
                                          child: textTemplate(
                                              title: textHeader,
                                              color: Colors.white,
                                              fontsize: 15),
                                        )
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 30,
                                        ),
                                        Expanded(
                                          child: textTemplate(
                                              title: ngayDK,
                                              color: Colors.white,
                                              fontsize: 15),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                  child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(3.0),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            textTemplate(
                                                title: trangthai,
                                                color: trangthai
                                                        .contains('Chờ đăng ký')
                                                    ? Color.fromARGB(
                                                        255, 202, 183, 14)
                                                    : CommonConsts.prkColor,
                                                fontsize: 15),
                                            Spacer(),
                                            Visibility(
                                              visible: tong != '0',
                                              child: OutlinedButton(
                                                style: CommonConsts
                                                    .buttonOutlineStyle
                                                    .copyWith(
                                                        backgroundColor:
                                                            MaterialStateProperty
                                                                .all(Color
                                                                    .fromARGB(
                                                                        255,
                                                                        106,
                                                                        145,
                                                                        244))),
                                                onPressed: () {
                                                  Get.to(
                                                      () => dichVuKetQua_View(),
                                                      arguments:
                                                          lstBenhNhan[index]);
                                                },
                                                child: textTemplate(
                                                    title: 'Chi tiết dịch vụ',
                                                    color: Colors.white,
                                                    fontsize: 15),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Visibility(
                                          visible: tong != '0',
                                          child: Row(
                                            children: [
                                              textTemplate(
                                                  title:
                                                      'Tổng dịch vụ: ' + tong,
                                                  color: CommonConsts.prkColor,
                                                  fontsize: 15),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Visibility(
                                                visible: chuaHoanThanh != '0' &&
                                                    !trangthai.contains(
                                                        'Chờ đăng ký'),
                                                child: textTemplate(
                                                    title: 'Chưa hoàn thành: ' +
                                                        chuaHoanThanh,
                                                    color: Color.fromARGB(
                                                        255, 174, 133, 11),
                                                    fontsize: 15),
                                              ),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Visibility(
                                                visible: hoanThanh != '0',
                                                child: textTemplate(
                                                    title: 'Hoàn thành: ' +
                                                        hoanThanh,
                                                    color: Colors.green,
                                                    fontsize: 15),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ))
                            ],
                          ),
                        );
                      })),
                ),
              ),
            ],
          )),
    );
  }

  Widget _buildFindBA(BuildContext context) {
    SignIn_Controller sign = Get.find();
    return Row(
      children: [
        Expanded(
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
        SizedBox(
          width: 50,
          child: IconButton(
              onPressed: () {
                // findDate.value = !findDate.value;
                // if (!findDate.value) {
                //   // FocusScope.of(context).requestFocus(focusTextKH);
                // }
              },
              icon: Obx(
                () => Icon(
                    findDate.value
                        ? FontAwesomeIcons.user
                        : FontAwesomeIcons.calendarCheck,
                    color: Colors.blue),
              )),
        )
      ],
    );
  }

  _buildTextTenKhachHang() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: Get.width - 70,
        child: Row(
          children: [
            textTemplate(title: 'Khách hàng'),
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
                    focusNode: focusTextKH,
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
                          getListPatient();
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

  _buildTextNgayKham(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: Get.width - 70,
        child: Row(
          children: [
            textTemplate(title: 'Ngày khám'),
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
                            txtDate.text = CommonFunts.toDateTime(value);
                            getListPatient();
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
}
