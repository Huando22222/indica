import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Services/Repo/SignIn/SignIn_repoImpl.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SignIn_Controller extends GetxController {
  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();
  Map infoSaveUser = {
    'username': '',
    'password': '',
    'ptnname': '',
    'empname': '',
    'ptnphone': '',
    'token': '',
    'DCOMID': '',
    'ClinicName': '',
    'EMPID': '',
    'humdeptid': '',
    'PTNID': '',
    'typeUser': 0,
    'dateSign': '',
    'hirid': '',
    'hirhid': '',
    'hirname': '',
    'hirhname': '',
    'roles': [],
    'notifi': true
  };
  bool sigIn = false;
  var mainViewExist = false.obs;
  var token = ''.obs;
  var ListClinic = <dynamic>[].obs;
  var DCOMID = ''.obs;
  var Username = ''.obs;
  var Password = ''.obs;
  var ClinicName = ''.obs;
  var EMPID = ''.obs;
  var humdeptid = ''.obs;
  var PTNID = ''.obs;
  var roles = [].obs;
  var lstPhongKham = [].obs;
  var storage = GetStorage();
  var ptnname = ''.obs;
  var empname = ''.obs;
  var ptnphone = ''.obs;
  var hirid = ''.obs;
  var hirhid = ''.obs;
  var specid = ''.obs;
  var hirname = ''.obs;
  var hirhname = ''.obs;
  var notifi = false.obs;
  var isAdminPage = false.obs;
  late SignIn_repoImpl signInRepo = SignIn_repoImpl();

  late TextEditingController userName_ctrler, password_ctrler;

  @override
  void onInit() {
    super.onInit();
    userName_ctrler = TextEditingController();
    password_ctrler = TextEditingController();
    signInRepo.initSignIn();
  }

  String? validUsername(String value) {
    if (value == '') return 'Ten dang nhap khong duoc rong';
    return null;
  }

  String? validPass(String value) {
    if (value == '') return 'Mat khau khong duoc rong';
    return null;
  }

  getListPK({String? dcomid}) async {
    if (!Get.isRegistered<PhongKhamController>())
      Get.put(PhongKhamController());
    PhongKhamController pkCtrl = Get.find();

    var list = await pkCtrl.Get_ListClinic(dcomid: dcomid);
    if (list.Succeeded) {
      return CommonFunts.TolowerAllkeys(list.Data as List);
    }
    return [];
  }

  Future<Result> SignIn() async {
    Result result = Result();
    var isValid = frmKey.currentState!.validate();
    if (!isValid) {
      result.Succeeded = false;
      result.Message = 'Validate false';
      return result;
    }
    frmKey.currentState!.save();

    result = await signInRepo.login(
        {'userName': userName_ctrler.text, 'password': password_ctrler.text});
    if (result.Succeeded) {
      var data = CommonFunts.convertTolowerAllkeys(result.Data);
      if (data['pause'] == false) {
        token.value = result.Data['jwToken'].toString();
        Username.value = result.Data['userName'].toString();
        Password.value = password_ctrler.text;
        infoSaveUser['token'] = result.Data['jwToken'].toString();
        infoSaveUser['username'] = result.Data['userName'].toString();
        infoSaveUser['password'] = password_ctrler.text;
        infoSaveUser['dateSign'] = DateTime.now().toString();

        var lstPK = await getListPK(dcomid: CommonConsts.DCOMID_main);
        infoSaveUser['lstPhongKham'] = lstPK;

        lstPhongKham.value = lstPK;
        if (lstPK != null) {
          DCOMID.value = CommonConsts.DCOMID_main;
          ClinicName.value = CommonConsts.ClinicName_main;
          infoSaveUser['DCOMID'] = CommonConsts.DCOMID_main;
          infoSaveUser['ClinicName'] = CommonConsts.ClinicName_main;
          if ((lstPK as List).length > 0) {
            roles.value = lstPK[0]['roles'];
            infoSaveUser['roles'] = lstPK[0]['roles'];
            if (lstPK.length == 1) {
              infoSaveUser['DCOMID'] = lstPK[0]['dcomid'];
              infoSaveUser['ClinicName'] = lstPK[0]['dcomname'];
              DCOMID.value = lstPK[0]['dcomid'];
              ClinicName.value = lstPK[0]['dcomname'];
              if (roles.contains(Roles.Doctor)) {
                Get.lazyPut(() => PhongKhamController());
                PhongKhamController pkCtrl = Get.find();
                var empIfo = await pkCtrl.Get_InfoDoctor();
                if (empIfo.Succeeded) {
                  EMPID.value = empIfo.Data['empid'];
                  humdeptid.value = empIfo.Data['humdeptid'];
                  empname.value = empIfo.Data['empname'];
                  infoSaveUser['EMPID'] = empIfo.Data['empid'];
                  infoSaveUser['empname'] = empIfo.Data['empname'];
                  infoSaveUser['humdeptid'] = empIfo.Data['humdeptid'];
                }
              } else if (roles.contains(Roles.Guest)) {
                Get.lazyPut(() => Patient_Controler());
                Patient_Controler ptCtrl = Get.find();
                var ptnIfo = await ptCtrl.Get_InfoPatient();
                if (ptnIfo.Succeeded) {
                  PTNID.value = ptnIfo.Data['ptnid'] ?? '';
                  ptnname.value = ptnIfo.Data['ptnname'] ?? '';
                  ptnphone.value = ptnIfo.Data['ptnphone'] ?? '';
                  infoSaveUser['PTNID'] = ptnIfo.Data['ptnid'];
                  infoSaveUser['ptnname'] = ptnIfo.Data['ptnname'];
                  infoSaveUser['ptnphone'] = ptnIfo.Data['ptnphone'];
                }
              } else if (roles.contains(Roles.Partner)) {
                Get.lazyPut(() => khamBenhController());
                khamBenhController kbCltr = Get.find();
                var ptnIfo = await kbCltr.Get_InfoPartner();
                if (ptnIfo.Succeeded) {
                  var inf =
                      CommonFunts.convertTolowerAllkeys(ptnIfo.Data as Map);
                  hirid.value = inf['hirid'] ?? '';
                  hirhid.value = inf['hirhid'] ?? '';
                  hirname.value = inf['hirname'] ?? '';
                  hirhname.value = inf['hirhname'] ?? '';
                  specid.value = inf['specid'] ?? '';
                  infoSaveUser['hirid'] = inf['hirid'] ?? '';
                  infoSaveUser['hirhid'] = inf['hirhid'] ?? '';
                  infoSaveUser['hirname'] = inf['hirname'] ?? '';
                  infoSaveUser['hirhname'] = inf['hirhname'] ?? '';
                  infoSaveUser['specid'] = inf['specid'] ?? '';
                }
              }
            }
          }
        }
        infoSaveUser['notifi'] = true;
        storage.write('loginInfo', infoSaveUser);
        userName_ctrler.text = '';
        password_ctrler.text = '';

        return result;
      } else {
        result.Succeeded = false;
        if (data['pause'] == true) {
          result.Message = 'Account has been locked';
          messageBox.show_nackbar(
              message: 'Tài khoản đã bị khóa!', duration: Duration(seconds: 3));
        }

        return result;
      }
    } else {
      print('err: ' + result.Message!);
      result.Succeeded = false;
      result.Message = 'SignIn false';
      return result;
    }
  }

  Future<Result> SignIn_Active(
      {required String username, required String pass}) async {
    Result result = Result();
    result = await signInRepo.login({'userName': username, 'password': pass});
    if (result.Succeeded) {
      token.value = result.Data['jwToken'].toString();
      Username.value = result.Data['userName'].toString();
      Password.value = pass;
      infoSaveUser['token'] = result.Data['jwToken'].toString();
      infoSaveUser['username'] = result.Data['userName'].toString();
      infoSaveUser['password'] = pass;
      infoSaveUser['dateSign'] = DateTime.now().toString();

      var lstPK = await getListPK(dcomid: CommonConsts.DCOMID_main);
      infoSaveUser['lstPhongKham'] = lstPK;

      lstPhongKham.value = lstPK;
      if (lstPK != null) {
        roles.value = lstPK[0]['roles'];
        infoSaveUser['roles'] = lstPK[0]['roles'];
        if (lstPK.length == 1) {
          infoSaveUser['DCOMID'] = lstPK[0]['dcomid'];
          infoSaveUser['ClinicName'] = lstPK[0]['dcomname'];
          DCOMID.value = lstPK[0]['dcomid'];
          ClinicName.value = lstPK[0]['dcomname'];
          if (roles.contains(Roles.Doctor)) {
            Get.lazyPut(() => PhongKhamController());
            PhongKhamController pkCtrl = Get.find();
            var empIfo = await pkCtrl.Get_InfoDoctor();
            if (empIfo.Succeeded) {
              EMPID.value = empIfo.Data['empid'];
              humdeptid.value = empIfo.Data['humdeptid'];
              empname.value = empIfo.Data['empname'];
              infoSaveUser['EMPID'] = empIfo.Data['empid'];
              infoSaveUser['empname'] = empIfo.Data['empname'];
              infoSaveUser['humdeptid'] = empIfo.Data['humdeptid'];
            }
          } else if (roles.contains(Roles.Guest)) {
            Get.lazyPut(() => Patient_Controler());
            Patient_Controler ptCtrl = Get.find();
            var ptnIfo = await ptCtrl.Get_InfoPatient();
            if (ptnIfo.Succeeded) {
              PTNID.value = ptnIfo.Data['ptnid'] ?? '';
              ptnname.value = ptnIfo.Data['ptnname'] ?? '';
              ptnphone.value = ptnIfo.Data['ptnphone'] ?? '';
              infoSaveUser['PTNID'] = ptnIfo.Data['ptnid'];
              infoSaveUser['ptnname'] = ptnIfo.Data['ptnname'];
              infoSaveUser['ptnphone'] = ptnIfo.Data['ptnphone'];
            }
          } else if (roles.contains(Roles.Partner)) {
            Get.lazyPut(() => khamBenhController());
            khamBenhController kbCltr = Get.find();
            var ptnIfo = await kbCltr.Get_InfoPartner();
            if (ptnIfo.Succeeded) {
              var inf = CommonFunts.convertTolowerAllkeys(ptnIfo.Data as Map);
              hirid.value = inf['hirid'] ?? '';
              hirhid.value = inf['hirhid'] ?? '';
              hirname.value = inf['hirname'] ?? '';
              hirhname.value = inf['hirhname'] ?? '';
              specid.value = inf['specid'] ?? '';
              infoSaveUser['hirid'] = inf['hirid'] ?? '';
              infoSaveUser['hirhid'] = inf['hirhid'] ?? '';
              infoSaveUser['hirname'] = inf['hirname'] ?? '';
              infoSaveUser['hirhname'] = inf['hirhname'] ?? '';
              infoSaveUser['specid'] = inf['specid'] ?? '';
            }
          }
        }
      }
      storage.write('loginInfo', infoSaveUser);

      return result;
    } else {
      print('err: ' + result.Message!);
      result.Succeeded = false;
      result.Message = 'SignIn false';
      return result;
    }
  }

  Future<Result> reSignIn(String userName, String password) async {
    Result result = Result();
    result =
        await signInRepo.login({'userName': userName, 'password': password});
    if (result.Succeeded) {
      token.value = result.Data['jwToken'].toString();
      // writeToken(token.value);
      // String tk = await readToken();
      // print('tk: $tk');
      Username.value = result.Data['userName'].toString();
      Password.value = password;
      infoSaveUser['token'] = result.Data['jwToken'].toString();
      infoSaveUser['username'] = result.Data['userName'].toString();
      infoSaveUser['password'] = password;
      storage.remove('loginInfo');
      storage.write('loginInfo', infoSaveUser);
      userName_ctrler.text = '';
      password_ctrler.text = '';
      return result;
    } else {
      print('err: ' + result.Message!);
      result.Succeeded = false;
      result.Message = 'SignIn false';
      return result;
    }
  }
}
