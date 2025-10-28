import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultKinhLac_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultServiceXetNghiem_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/resultService_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/lichSuDungThuoc_BenhNhan.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class tracuBs_View extends StatelessWidget {
  tracuBs_View({Key? key}) : super(key: key);

  final findDate = true.obs;
  final listExDate = [].obs;
  final listService = [].obs;
  final selectIndexExDate = 0.obs;
  final selectIndexExService = 0.obs;
  final selectIndexPTN = 0.obs;
  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();
  final TextEditingController txtPtnname = TextEditingController();
  final TextEditingController txtDate = TextEditingController();
  final lstPTN = [].obs;
  final grpLichSuOption = 0.obs;
  final focusTextKH = FocusNode();
  final ClassLichSuToaThoc = lichSuDungThuoc_BenhNhan();
  Get_listPTNID() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    khamBenhController kbCtrl = Get.find();
    listExDate.value = [];
    ClassLichSuToaThoc.listExDateToaThuoc.value = [];
    selectIndexPTN.value = 0;
    listService.value = [];
    if (findDate.value) {
      String date = CommonFunts.convertDateString(txtDate.text);
      var res = await kbCtrl.Get_PTN001(ptnname: '', regdate: date);
      if (res.Succeeded) {
        lstPTN.value = CommonFunts.TolowerAllkeys(res.Data as List);
      }
    } else {
      String ptnName = txtPtnname.text;
      if (ptnName != '') {
        var res = await kbCtrl.Get_PTN001(ptnname: ptnName, regdate: '');
        if (res.Succeeded) {
          lstPTN.value = CommonFunts.TolowerAllkeys(res.Data as List);
        }
      } else {
        messageBox.show_nackbar(
            message: 'Chưa nhập tên cần tìm.',
            iconwarning: TypeIconWarning.info);
      }
    }
    if (lstPTN.length > 0) getListExDate();
    CommonConsts.showdismiss();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  getListSerVice() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    String exDate = CommonFunts.toDateTime(
        listExDate[selectIndexExDate.value]['exdate'],
        formatDate: 'yyyy-MM-dd');
    String ptnId = lstPTN[selectIndexPTN.value]['ptnid'];
    var res = await ptCtrl.Get_ListExServicebyPTNID(ptnid: ptnId, date: exDate);
    if (res.Succeeded) {
      listService.value = CommonFunts.TolowerAllkeys(res.Data);
    }
    CommonConsts.showdismiss();
  }

  getListExDate() async {
    listExDate.value = [];
    listService.value = [];
    selectIndexExDate.value = 0;
    //selectIndexExService.value = 0;

    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    String ptnId = lstPTN[selectIndexPTN.value]['ptnid'];
    var res = await ptCtrl.Get_ListExDateByPTNID(ptnid: ptnId);
    if (res.Succeeded) {
      listExDate.value = CommonFunts.TolowerAllkeys(res.Data);
    }
    if (listExDate.length > 0) {
      getListSerVice();
    }
    ClassLichSuToaThoc.pntid.value =
        lstPTN[selectIndexPTN.value]['ptnid'] ?? '';
    ClassLichSuToaThoc.getListExDateToaThuoc();
    // if (!Get.isRegistered<BottomNav_Controller>())
    //   Get.put(BottomNav_Controller);
  }

  @override
  Widget build(BuildContext context) {
    txtDate.text = DateFormat('dd/MM/yyyy').format(DateTime.now()).toString();
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    Get_listPTNID();

    return SafeArea(
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Tra cứu'),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Container(
            height: Get.height + 110,
            child: Column(
              children: [
                _buildFindBA(context),
                _buildListPatient(),
                Expanded(child: _buildLichSuKhamBenh())
              ],
            ),
          ),
        ),
      ),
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
        Visibility(
          visible: sign.roles.contains(Roles.Guest)
              ? false
              : sign.roles.contains(Roles.Doctor)
                  ? true
                  : false,
          child: SizedBox(
            width: 50,
            child: IconButton(
                onPressed: () {
                  findDate.value = !findDate.value;
                  if (!findDate.value) {
                    // FocusScope.of(context).requestFocus(focusTextKH);
                  }
                },
                icon: Obx(
                  () => Icon(
                      findDate.value
                          ? FontAwesomeIcons.user
                          : FontAwesomeIcons.calendarCheck,
                      color: Colors.blue),
                )),
          ),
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
                          Get_listPTNID();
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
                            // String date = CommonFunts.toDateTime(value,
                            //     formatDate: "yyyy-MM-dd");
                            txtDate.text = CommonFunts.toDateTime(value);
                            Get_listPTNID();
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

  _buildItemLichSuKhamBenh(dynamic data, int index) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Container(
        decoration: CommonConsts.decorItemList(),
        child: ListTile(
          onTap: () {
            selectIndexExService.value = index;
            if (data['isreport'] == true) {
              if (CommonConsts.FOMESCurrentType == CommonConsts.FOMES_STYPE) {
                Get.to(() => resultService_View(), arguments: data);
              } else if (CommonConsts.FOMESCurrentType ==
                  CommonConsts.FOMES_TYPE) {
                if (data['grptype'] == 4) {
                  Get.to(() => resultKinhLac_View(), arguments: data);
                } else if (data['sernamevn'] != 'Xét nghiệm') {
                  Get.to(() => resultService_View(), arguments: data);
                } else if (data['sernamevn'] == 'Xét nghiệm') {
                  Get.to(() => resultServiceXetNghiem_View(), arguments: data);
                }
              }
            }
          },
          title: Text(
            data['sernamevn'] ?? '',
            style: CommonConsts.TextStyle_titileListView.copyWith(
                color: Colors.blue),
          ),
          trailing: data['isreport'] == true
              ? OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(side: BorderSide.none),
                  child: Icon(
                    FontAwesomeIcons.circleCheck,
                    color: Colors.blue,
                    size: 25,
                  ),
                )
              : Text(''),
        ),
      ),
    );
  }

  _buildListPatient() {
    return Container(
      height: Get.height * 0.3,
      child: Obx(() => ListView.builder(
          itemCount: lstPTN.length,
          itemBuilder: (context, index) {
            return _buildItmPTN(index);
          })),
    );
  }

  _buildLichSuKhamBenh() {
    return Container(
      child: Obx(() => Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                    padding: const EdgeInsets.only(left: 10),
                    height: 40,
                    decoration: CommonConsts.decorPanelGroupKhamBenh(),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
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
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(color: CommonConsts.prkColor),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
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
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(color: CommonConsts.prkColor),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
              grpLichSuOption.value == 0
                  ? lichSuKHamBenh()
                  : ClassLichSuToaThoc.buildLichSuToaThuoc()
            ],
          )),
    );
  }

  _buildItmPTN(int index) {
    return Stack(children: [
      Padding(
        padding: const EdgeInsets.all(5.0),
        child: Container(
          decoration: CommonConsts.decorItemList(),
          child: ListTile(
              onTap: () {
                selectIndexPTN.value = index;
                ClassLichSuToaThoc.pntid.value = lstPTN[index]['ptnid'] ?? '';
                ClassLichSuToaThoc.getListExDateToaThuoc();
                getListExDate();
              },
              title: Row(
                children: [
                  textTemplate(
                      title: lstPTN[index]['ptnid'].toString().substring(4),
                      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                          color: Colors.green, fontSize: 15)),
                  SizedBox(
                    width: 5,
                  ),
                  textTemplate(
                      title: lstPTN[index]['ptnname'],
                      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                        color: CommonConsts.prkColor,
                      ))
                ],
              ),
              subtitle: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: 350,
                      child: Row(
                        children: [
                          textTemplate(
                              title: 'Giới tính: ',
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: Colors.green)),
                          textTemplate(
                              title: lstPTN[index]['ptnsex'],
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(
                                color: CommonConsts.prkColor,
                              )),
                          SizedBox(
                            width: 10,
                          ),
                          textTemplate(
                              title: 'Tuổi: ',
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: Colors.green)),
                          textTemplate(
                              title: lstPTN[index]['ptnage'],
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(
                                color: CommonConsts.prkColor,
                              )),
                          SizedBox(
                            width: 10,
                          ),
                          textTemplate(
                              title: 'Điện thoại: ',
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  color: Colors.green)),
                          textTemplate(
                              title: lstPTN[index]['ptnphone'],
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(
                                color: CommonConsts.prkColor,
                              ))
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      textTemplate(
                          title: 'Điạ chỉ: ',
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: Colors.green)),
                      SizedBox(
                          width: Get.width * 0.7,
                          child: textTemplate(
                              title: lstPTN[index]['ptnfulladd'],
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(
                                color: CommonConsts.prkColor,
                              )))
                    ],
                  )
                ],
              )),
        ),
      ),
      Obx(() => Visibility(
            visible: selectIndexPTN.value == index,
            child: Positioned(
                right: 0,
                width: 35,
                child: Icon(
                  Icons.check_circle_rounded,
                  color: Colors.green,
                  size: 35,
                )),
          )),
    ]);
  }

  Widget lichSuKHamBenh() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
              height: 45,
              child: Obx(() => ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: listExDate.length,
                  itemBuilder: ((context, index) {
                    return _buildItemDate(listExDate[index], index);
                  })))),
        ),
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: SingleChildScrollView(
            child: Container(
                height: 250,
                child: Obx(() => ListView.builder(
                    itemCount: listService.length,
                    itemBuilder: ((context, index) {
                      return _buildItemLichSuKhamBenh(
                          listService[index], index);
                    })))),
          ),
        ),
      ],
    );
  }
}
