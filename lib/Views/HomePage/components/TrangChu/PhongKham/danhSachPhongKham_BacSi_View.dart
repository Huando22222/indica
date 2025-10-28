import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class danhSachPhongKham_BacSi_View extends StatefulWidget {
  danhSachPhongKham_BacSi_View({Key? key}) : super(key: key);

  @override
  State<danhSachPhongKham_BacSi_View> createState() =>
      _danhSachPhongKham_BacSi_ViewState();
}

class _danhSachPhongKham_BacSi_ViewState
    extends State<danhSachPhongKham_BacSi_View> {
  var selectIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    var pkCtrl = Get.put(PhongKhamController());

    pkCtrl.Get_ListClinic();
    SignIn_Controller signCtrl = Get.find();
    if (signCtrl.roles.contains(Roles.Guest)) {
      Get.put(Patient_Controler());
    }
    signCtrl.DCOMID.value = '';
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Scaffold(
          body: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              SizedBox(
                height: 50,
                child: Container(
                    decoration: CommonConsts.decorAppbar,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Center(
                              child: Padding(
                            padding: const EdgeInsets.only(left: 50),
                            child: Text(
                              keyLang.a_66_Chon_phong_kham.tr,
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  color: Colors.white, fontSize: 20),
                            ),
                          )),
                        ),
                        SizedBox(
                          width: 50,
                          child: IconButton(
                            icon: Icon(
                              Icons.login_outlined,
                              color: Colors.white,
                              size: 30,
                            ),
                            onPressed: () async {
                              var res = await pkCtrl.Get_Roles(
                                  dcomid: signCtrl.ListClinic[selectIndex.value]
                                      ['dcomid']);
                              List<dynamic> lstRoles = [];
                              if (res.Succeeded) {
                                lstRoles = res.Data;
                              }
                              if (lstRoles.length <= 0) {
                                messageBox.show_nackbar(
                                    message: 'Tài khoản chưa được phân quyền');
                                return;
                              } else {
                                signCtrl.roles.value = lstRoles;
                              }
                              if (selectIndex < 0) {
                                messageBox.show_nackbar(
                                    message:
                                        keyLang.a_67_Chua_chon_phong_kham.tr);
                              } else {
                                dynamic item =
                                    signCtrl.ListClinic[selectIndex.value];
                                if (item["constring"] == "" ||
                                    item["constring"] == null) {
                                  messageBox.show_nackbar(
                                      message: keyLang
                                          .a_69_Chua_cau_hinh_ket_noi.tr);
                                } else {
                                  CommonConsts.showWaitData(
                                      keyLang.a_68_Dang_tai_du_lieu.tr);
                                  signCtrl.DCOMID.value = signCtrl
                                      .ListClinic[selectIndex.value]["dcomid"]
                                      .toString();
                                  signCtrl.ClinicName.value = signCtrl
                                      .ListClinic[selectIndex.value]["dcomname"]
                                      .toString();
                                  if (signCtrl.roles.contains(Roles.Doctor)) {
                                    var empId = await pkCtrl.Get_InfoDoctor();
                                    if (!empId.Succeeded) {
                                      CommonConsts.showdismiss();
                                      messageBox.show_nackbar(
                                          message:
                                              'Tài khoản không đăng nhập được vào phòng khám này, vui lòng liên hệ quản trị viên!');

                                      return;
                                    }
                                    signCtrl.EMPID.value = empId.Data["empid"];
                                    signCtrl.humdeptid.value =
                                        empId.Data["humdeptid"];

                                    signCtrl.infoSaveUser['ClinicName'] =
                                        signCtrl.ListClinic[selectIndex.value]
                                            ["dcomname"];
                                    signCtrl.infoSaveUser['DCOMID'] =
                                        signCtrl.ListClinic[selectIndex.value]
                                            ["dcomid"];
                                    signCtrl.infoSaveUser['EMPID'] =
                                        empId.Data["empid"];
                                    signCtrl.infoSaveUser['empname'] =
                                        empId.Data["empname"];
                                    signCtrl.infoSaveUser['humdeptid'] =
                                        empId.Data["humdeptid"];
                                    signCtrl.infoSaveUser['roles'] = lstRoles;

                                    GetStorage().write(
                                        'loginInfo', signCtrl.infoSaveUser);
                                  } else {
                                    if (!Get.isRegistered<Patient_Controler>())
                                      Get.put(Patient_Controler());

                                    Patient_Controler patientCtrler =
                                        Get.find();
                                    var resPtn =
                                        await patientCtrler.Get_InfoPatient();
                                    if (resPtn.Data != null) {
                                      signCtrl.PTNID.value =
                                          resPtn.Data["ptnid"].toString();
                                      signCtrl.infoSaveUser['PTNID'] =
                                          resPtn.Data["ptnid"].toString();
                                      signCtrl.infoSaveUser['ptnname'] =
                                          resPtn.Data["ptnname"];
                                      signCtrl.infoSaveUser['ptnphone'] =
                                          resPtn.Data["ptnphone"];
                                    }
                                    signCtrl.infoSaveUser['ClinicName'] =
                                        signCtrl.ListClinic[selectIndex.value]
                                            ["dcomname"];
                                    signCtrl.infoSaveUser['DCOMID'] =
                                        signCtrl.ListClinic[selectIndex.value]
                                            ["dcomid"];

                                    GetStorage().write(
                                        'loginInfo', signCtrl.infoSaveUser);
                                  }

                                  if (signCtrl.mainViewExist.value) {
                                    CommonConsts.showdismiss();
                                    Get.back();
                                  } else {
                                    CommonConsts.showdismiss();
                                    try {
                                      bool isRegister = Get.isRegistered<
                                          BottomNav_Controller>();
                                      if (!isRegister)
                                        // Get.lazyPut<BottomNav_Controller>(
                                        //     () => BottomNav_Controller());
                                        signCtrl.mainViewExist.value = true;
                                      Get.offAllNamed(CusRouteName.mainPage);
                                    } catch (e) {
                                      print(e);
                                    }
                                  }
                                }
                              }
                            },
                          ),
                        )
                      ],
                    )),
              ),
              Expanded(
                child: Obx(() => ListView.builder(
                      itemCount: signCtrl.ListClinic.length,
                      itemBuilder: (context, index) {
                        var name = signCtrl.ListClinic[index]["dcomname"];

                        return Obx(() => Container(
                              decoration: CommonConsts.decorItemList(),
                              child: ListTile(
                                title: Text(
                                  name,
                                  style: CommonConsts.TextStyle_Font01.copyWith(
                                      fontSize: 18),
                                ),
                                selectedColor: Colors.green,
                                selected: selectIndex.value == index,
                                onTap: () {
                                  selectIndex.value = index;
                                  signCtrl.DCOMID.value = signCtrl
                                      .ListClinic[index]["dcomid"]
                                      .toString();
                                  signCtrl.infoSaveUser["DCOMID"] =
                                      signCtrl.DCOMID.value;
                                  signCtrl.infoSaveUser["ClinicName"] = signCtrl
                                      .ListClinic[index]["dcomname"]
                                      .toString();

                                  //print(signCtrl.DCOMID.value);
                                },
                              ),
                            ));
                      },
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
