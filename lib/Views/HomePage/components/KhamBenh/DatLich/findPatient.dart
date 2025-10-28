import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Models/IdUser/IdUserInfo.dart';
import 'package:fomes_mobile/Models/IdUser/userInfo.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/CaiDat/thongTinCaNhan_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/DoiTac/guiBenh/thongTinBenhNhan_View.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class findPatient extends GetxController {
  SignIn_Controller sign = Get.find();
  final txtFindText = TextEditingController();
  final isFindPhone = false.obs;
  final listPtn = [].obs;

  IdUserInfo? InfoUser_Hir;
  final Color subTitleColor = Color.fromARGB(255, 26, 118, 31);
  Map ptnChoose = {}.obs;
  Icon setIconFind() {
    return Icon(
      isFindPhone.value == true
          ? FontAwesomeIcons.user
          : FontAwesomeIcons.calendarCheck,
      color: Colors.blue,
    );
  }

  String hintString() {
    return isFindPhone.value == false
        ? 'Nhập tên khách hàng...'
        : 'Nhập số điện thoại...';
  }

  findPtn() async {
    FocusManager.instance.primaryFocus!.unfocus();
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    listPtn.value = [];
    ptnChoose = {}.obs;
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await ptCtrl.Get_ListPTN(
        ptnName: !isFindPhone.value ? txtFindText.text : '',
        ptnPhone: isFindPhone.value ? txtFindText.text : '');
    if (res.Succeeded) {
      listPtn.value = CommonFunts.TolowerAllkeys(res.Data as List);
    }
    if (listPtn.length > 0)
      CommonConsts.showdismiss();
    else {
      CommonConsts.showdismiss();
      messageBox.show_nackbar(
          message: 'Không có dữ liệu tìm kiếm',
          iconwarning: TypeIconWarning.info);
    }
  }

  findPtn_Hir() async {
    FocusManager.instance.primaryFocus!.unfocus();
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    listPtn.value = [];
    ptnChoose = {}.obs;
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);

    var res = await ptCtrl.Get_ListPTN(
        ptnName: !isFindPhone.value ? txtFindText.text : '',
        ptnPhone: isFindPhone.value ? txtFindText.text : '',
        hirid: sign.hirid.value,
        hirhid: sign.hirhid.value);
    if (res.Succeeded) {
      listPtn.value = CommonFunts.TolowerAllkeys(res.Data as List);
    }
    if (listPtn.length > 0)
      CommonConsts.showdismiss();
    else {
      CommonConsts.showdismiss();
      messageBox.show_nackbar(
          message: 'Không có dữ liệu tìm kiếm',
          iconwarning: TypeIconWarning.info);
    }
  }

  Future showFindPatient(BuildContext context) => showDialog(
      context: context,
      builder: (context) => AlertDialog(
            insetPadding: const EdgeInsets.all(5),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.0))),
            contentPadding: EdgeInsets.zero,
            content: SingleChildScrollView(
              child: Container(
                color: Color.fromARGB(255, 125, 232, 168).withOpacity(0.2),
                width: Get.width,
                height: Get.height * 0.8,
                child: Column(
                  children: [
                    SizedBox(
                      height: 40,
                      child: Center(
                          child: textTemplate(
                              title: 'Tìm khách hàng',
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  color: CommonConsts.prkColor, fontSize: 20))),
                    ),
                    Divider(
                      thickness: 3,
                      color: Colors.green,
                    ),
                    Obx(() => Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            txt_Find(
                                // keyboardType: isFindPhone.value
                                //     ? TextInputType.number
                                //     : TextInputType.name,
                                hintText: hintString(),
                                witdh: Get.width * 0.8,
                                controller: txtFindText,
                                onPressed: () {
                                  findPtn();
                                }),
                            IconButton(
                                onPressed: () {
                                  isFindPhone.value = !isFindPhone.value;
                                },
                                icon: setIconFind())
                          ],
                        )),
                    Container(
                      color: Colors.white,
                      height: Get.height * 0.6,
                      child: Obx(() => ListView.builder(
                          itemCount: listPtn.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                                title: textTemplate(
                                    title: listPtn[index]['ptnname']),
                                subtitle: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 5.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    textTemplate(
                                                        title: 'Giới tính: ',
                                                        style: CommonConsts
                                                                .TextStyle_Font01_Regular
                                                            .copyWith(
                                                                color:
                                                                    subTitleColor,
                                                                fontSize: 11)),
                                                    textTemplate(
                                                        title: listPtn[index]
                                                            ['ptnsex'],
                                                        style: CommonConsts
                                                                .TextStyle_Font01_Regular
                                                            .copyWith(
                                                                color:
                                                                    CommonConsts
                                                                        .prkColor,
                                                                fontSize: 11))
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    textTemplate(
                                                        title: '  Tuổi: ',
                                                        style: CommonConsts
                                                                .TextStyle_Font01_Regular
                                                            .copyWith(
                                                                color:
                                                                    subTitleColor,
                                                                fontSize: 11)),
                                                    textTemplate(
                                                        title: listPtn[index]
                                                            ['ptnage'],
                                                        style: CommonConsts
                                                                .TextStyle_Font01_Regular
                                                            .copyWith(
                                                                color:
                                                                    CommonConsts
                                                                        .prkColor,
                                                                fontSize: 11))
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    textTemplate(
                                                        title: '  Điện thoại: ',
                                                        style: CommonConsts
                                                                .TextStyle_Font01_Regular
                                                            .copyWith(
                                                                color:
                                                                    subTitleColor,
                                                                fontSize: 11)),
                                                    textTemplate(
                                                        title: listPtn[index]
                                                                ['ptnphone'] ??
                                                            '',
                                                        style: CommonConsts
                                                                .TextStyle_Font01_Regular
                                                            .copyWith(
                                                                color:
                                                                    CommonConsts
                                                                        .prkColor,
                                                                fontSize: 11))
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 5.0),
                                      child: Row(
                                        children: [
                                          textTemplate(
                                              title: 'Địa chỉ: ',
                                              style: CommonConsts
                                                      .TextStyle_Font01_Regular
                                                  .copyWith(
                                                      color: subTitleColor,
                                                      fontSize: 11)),
                                          Expanded(
                                            child: Text(
                                              listPtn[index]['ptnfulladd'],
                                              style: CommonConsts
                                                      .TextStyle_Font01_Regular
                                                  .copyWith(
                                                      color:
                                                          CommonConsts.prkColor,
                                                      fontSize: 11),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                trailing: IconButton(
                                  onPressed: () {
                                    ptnChoose = listPtn[index];
                                    Get.back();
                                  },
                                  icon: Icon(
                                    Icons.get_app_outlined,
                                    color: CommonConsts.prkColor,
                                  ),
                                ));
                          })),
                    ),
                    Expanded(
                      child: Container(
                        color: Colors.white,
                        height: 30,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                                onPressed: () {
                                  Get.back();
                                },
                                child: Text('Hoàn thành'))
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ));
  Future<dynamic> showFindPatient_ForHir(BuildContext context) => showDialog(
      context: context,
      builder: (context) => AlertDialog(
            insetPadding: const EdgeInsets.all(5),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.0))),
            contentPadding: EdgeInsets.zero,
            content: SingleChildScrollView(
              child: Container(
                color: Color.fromARGB(255, 125, 232, 168).withOpacity(0.2),
                width: Get.width,
                height: Get.height * 0.8,
                child: Column(
                  children: [
                    SizedBox(
                      height: 40,
                      child: Center(
                          child: textTemplate(
                              title: 'Tìm khách hàng',
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  color: CommonConsts.prkColor, fontSize: 20))),
                    ),
                    Divider(
                      thickness: 3,
                      color: Colors.green,
                    ),
                    Obx(() => Row(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 5,
                                ),
                                txt_Find(
                                    hintText: hintString(),
                                    witdh: Get.width * 0.6,
                                    controller: txtFindText,
                                    onPressed: () {
                                      findPtn_Hir();
                                    }),
                                IconButton(
                                    onPressed: () {
                                      isFindPhone.value = !isFindPhone.value;
                                    },
                                    icon: setIconFind())
                              ],
                            ),
                            // IconButton(
                            //     onPressed: () async {
                            //       //thêm mới khách hàng
                            //       IdUserInfo? resInfoUser = await Get.to(
                            //           () => thongTinBenhNhan_View());
                            //       if (resInfoUser != null) {
                            //         InfoUser_Hir = resInfoUser;
                            //         Get.back();
                            //       }
                            //     },
                            //     icon: Icon(
                            //       FontAwesomeIcons.personCirclePlus,
                            //       color: Colors.blue,
                            //       size: 28,
                            //     ))
                          ],
                        )),
                    Container(
                      color: Colors.white,
                      height: Get.height * 0.6,
                      child: Obx(() => ListView.builder(
                          itemCount: listPtn.length,
                          itemBuilder: (context, index) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: SizedBox(
                                width: Get.width,
                                child: ListTile(
                                    title: textTemplate(
                                        title: listPtn[index]['ptnname']),
                                    subtitle: Column(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 5.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  textTemplate(
                                                      title: 'Giới tính: ',
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              color:
                                                                  subTitleColor,
                                                              fontSize: 11)),
                                                  textTemplate(
                                                      title: listPtn[index]
                                                          ['ptnsex'],
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              color:
                                                                  CommonConsts
                                                                      .prkColor,
                                                              fontSize: 11))
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  textTemplate(
                                                      title: '  Tuổi: ',
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              color:
                                                                  subTitleColor,
                                                              fontSize: 11)),
                                                  textTemplate(
                                                      title: listPtn[index]
                                                          ['ptnage'],
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              color:
                                                                  CommonConsts
                                                                      .prkColor,
                                                              fontSize: 11))
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  textTemplate(
                                                      title: '  Điện thoại: ',
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              color:
                                                                  subTitleColor,
                                                              fontSize: 11)),
                                                  textTemplate(
                                                      title: listPtn[index]
                                                              ['ptnphone'] ??
                                                          '',
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              color:
                                                                  CommonConsts
                                                                      .prkColor,
                                                              fontSize: 11))
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 5.0),
                                          child: Row(
                                            children: [
                                              textTemplate(
                                                  title: 'Địa chỉ: ',
                                                  style: CommonConsts
                                                          .TextStyle_Font01_Regular
                                                      .copyWith(
                                                          color: subTitleColor,
                                                          fontSize: 11)),
                                              Expanded(
                                                child: Text(
                                                  listPtn[index]['ptnfulladd'],
                                                  style: CommonConsts
                                                          .TextStyle_Font01_Regular
                                                      .copyWith(
                                                          color: CommonConsts
                                                              .prkColor,
                                                          fontSize: 11),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    trailing: IconButton(
                                      onPressed: () {
                                        ptnChoose = listPtn[index];
                                        Get.back();
                                      },
                                      icon: Icon(
                                        Icons.get_app_outlined,
                                        color: CommonConsts.prkColor,
                                      ),
                                    )),
                              ),
                            );
                          })),
                    ),
                    Expanded(
                      child: Container(
                        color: Colors.white,
                        height: 30,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                                onPressed: () {
                                  Get.back();
                                },
                                child: Text('Hoàn thành'))
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ));
}
