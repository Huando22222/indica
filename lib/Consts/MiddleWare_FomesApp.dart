// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/Routes_FomesApp.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '/Consts/CommonConsts.dart';
import '/Consts/Routes.dart';
import '/Controllers/SigIn/SignIn_Controller.dart';

class Checklogin_FomesApp extends GetMiddleware {
  final storage = GetStorage();
  @override
  RouteSettings? redirect(String? route) {
    if (CommonConsts.DCOMID_main == '') {
      final _DCOMID_main = storage.read('DCOMID_main');
      // storage.remove('DCOMID_main');
      if (_DCOMID_main != null) {
        if (_DCOMID_main['DCOM_type'] == 'FOMES') {
          //cho chạy main phòng mạch
          CommonConsts.DCOMID_main = _DCOMID_main['DCOMID_main'];
          CommonConsts.ClinicName_main = _DCOMID_main['DCOM_name'];
          CommonConsts.FOMESCurrentType = 'FOMES';
        } else if (_DCOMID_main['DCOM_type'] == 'FOMES_S') {
          CommonConsts.DCOMID_main = _DCOMID_main['DCOMID_main'];
          CommonConsts.ClinicName_main = _DCOMID_main['DCOM_name'];
          CommonConsts.FOMESCurrentType = 'FOMES_S';
        }
      } else {
        return const RouteSettings(name: CusRouteName_FomesApp.chooseServerUrl);
      }
    }
    // storage.remove('url_Store');
    // storage.remove('loginInfo');
    final url_Store = storage.read('url_Store');
    if (url_Store == null) {
      return const RouteSettings(
          name: CusRouteName.chooseUrlView, arguments: {'toMain': true});
    } else {
      final infoLogin = storage.read('loginInfo');
      urlBase.url_Base = url_Store['url_Store'].toString();
      if (infoLogin == null) {
        final sigInReg = Get.isRegistered<SignIn_Controller>();
        if (sigInReg) {
          SignIn_Controller sigIn_ = Get.find();
          sigIn_.DCOMID.value = CommonConsts.DCOMID_main;
          sigIn_.ClinicName.value = CommonConsts.ClinicName_main;
          if (sigIn_.sigIn == false) {
            if (sigIn_.token == '') {
              return const RouteSettings(
                  name: CusRouteName.HomePage_View_NotSignIn);
            } else {
              sigIn_.sigIn = true;
              const RouteSettings(name: CusRouteName.mainPage);
            }
          }
        } else {
          return const RouteSettings(name: CusRouteName.dangNhap);
        }
      } else {
        bool sigInReg = Get.isRegistered<SignIn_Controller>();
        if (sigInReg) {
          if (infoLogin['username'].toString() == '' ||
              infoLogin['token'].toString() == '' ||
              infoLogin['password'].toString() == '') {
            return const RouteSettings(name: CusRouteName.dangNhap);
          } else {
            SignIn_Controller sign = Get.find();
            sign.infoSaveUser['token'] = infoLogin['token'].toString();
            sign.infoSaveUser['username'] = infoLogin['username'].toString();
            sign.infoSaveUser['password'] = infoLogin['password'].toString();
            sign.infoSaveUser['DCOMID'] = infoLogin['DCOMID'].toString();
            sign.infoSaveUser['ClinicName'] =
                infoLogin['ClinicName'].toString();
            sign.infoSaveUser['EMPID'] = infoLogin['EMPID'].toString();
            sign.infoSaveUser['humdeptid'] = infoLogin['humdeptid'].toString();
            sign.infoSaveUser['PTNID'] = infoLogin['PTNID'].toString();
            sign.infoSaveUser['ptnname'] = infoLogin['ptnname'].toString();
            sign.infoSaveUser['empname'] = infoLogin['empname'].toString();
            sign.infoSaveUser['ptnphone'] = infoLogin['ptnphone'].toString();
            sign.infoSaveUser['dateSign'] = infoLogin['dateSign'].toString();
            sign.infoSaveUser['roles'] = infoLogin['roles'];
            sign.infoSaveUser['lstPhongKham'] = infoLogin['lstPhongKham'];

            sign.infoSaveUser['hirid'] = infoLogin['hirid'].toString();
            sign.infoSaveUser['hirhid'] = infoLogin['hirhid'].toString();
            sign.infoSaveUser['hirname'] = infoLogin['hirname'].toString();
            sign.infoSaveUser['hirhname'] = infoLogin['hirhname'].toString();
            sign.infoSaveUser['specid'] = infoLogin['specid'].toString();

            sign.roles.value = infoLogin['roles'] ?? [];
            sign.lstPhongKham.value = infoLogin['lstPhongKham'];
            sign.token.value = infoLogin['token'].toString();
            sign.Username.value = infoLogin['username'].toString();
            sign.Password.value = infoLogin['password'].toString();
            sign.DCOMID.value = infoLogin['DCOMID'].toString();
            // sign.ClinicName.value = infoLogin['ClinicName'].toString();
            sign.EMPID.value =
                infoLogin['EMPID'] == null ? '' : infoLogin['EMPID'].toString();
            sign.empname.value =
                infoLogin['EMPID'] == null ? '' : infoLogin['empname'];
            sign.humdeptid.value = infoLogin['EMPID'] == null
                ? ''
                : infoLogin['humdeptid'].toString();
            sign.PTNID.value =
                (infoLogin['PTNID'] == null || infoLogin['PTNID'] == 'null')
                    ? ''
                    : infoLogin['PTNID'].toString();

            sign.ptnname.value =
                (infoLogin['PTNID'] == null || infoLogin['PTNID'] == 'null')
                    ? ''
                    : infoLogin['ptnname'].toString();
            sign.ptnphone.value =
                (infoLogin['PTNID'] == null || infoLogin['PTNID'] == 'null')
                    ? ''
                    : infoLogin['ptnphone'].toString();
            sign.hirid.value = infoLogin['hirid'].toString();
            sign.specid.value = infoLogin['specid'].toString();
            sign.hirhid.value = infoLogin['hirhid'].toString();
            sign.hirname.value = infoLogin['hirname'].toString();
            sign.hirhname.value = infoLogin['hirhname'].toString();
            sign.notifi.value = infoLogin['notifi'];
            // if (infoLogin['DCOMID'] == null || infoLogin['DCOMID'] == 'null') {
            //   return RouteSettings(name: CusRouteName.danhSachPhongKham);
            // }
          }
        }
      }
    }
    // storage.remove('loginInfo');

    return null;
  }
}

class CheckSelectPhongKham_FomesApp extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final sigInReg = Get.isRegistered<SignIn_Controller>();

    if (sigInReg) {
      SignIn_Controller sigIn_ = Get.find();
      if (sigIn_.lstPhongKham.isNotEmpty ||
          (sigIn_.DCOMID.value != '' && sigIn_.lstPhongKham.isNotEmpty)) {
        sigIn_.DCOMID.value = sigIn_.lstPhongKham[0]['dcomid'];
        sigIn_.ClinicName.value = sigIn_.lstPhongKham[0]['dcomname'];
        if (sigIn_.Username.value != '') {
          return null;
          // if (sigIn_.roles.contains(Roles.Admin)) {
          //   return const RouteSettings(name: CusRouteName.HomePage_Admin);
          // } else {
          //   return null;
          // }
        } else {
          return const RouteSettings(
              name: CusRouteName.HomePage_View_NotSignIn);
        }
      } else if (sigIn_.Username.value != '' && !sigIn_.roles.isNotEmpty) {
        return const RouteSettings(name: CusRouteName.HomePage_View_NotActive);
      }
      // else if (sigIn_.lstPhongKham.length > 1) { nhiều phòng khám
      //   return RouteSettings(name: CusRouteName.danhSachPhongKham);
      // }
      else {
        return const RouteSettings(name: CusRouteName.HomePage_View_NotSignIn);
      }
    } else {
      return const RouteSettings(name: CusRouteName.dangNhap);
    }
  }
}
