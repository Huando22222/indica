import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Services/Repo/Patient/Patient_repoImpl.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class Patient_Controler extends GetxController {
  Patient_repoImpl patient_Repo = Patient_repoImpl();

  final SignIn_Controller signCtrl = Get.find();
  @override
  void onInit() {
    super.onInit();
    if (!Get.isRegistered<SignIn_Controller>()) Get.put(SignIn_Controller());
    patient_Repo.initHtppService();
  }

  Future<Result> Get_InfoPatient() async {
    var result = await patient_Repo.Get_InfoPatient({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': ''
    });
    return result;
  }

  Future<Result> Get_Sche002byUserName() async {
    var result = await patient_Repo.Get_Sche002byUserName({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': 'string'
    });
    return result;
  }

  Future<Result> Get_ListExDate() async {
    var result = await patient_Repo.Get_ListExDate({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': 'string'
    });
    return result;
  }

  Future<Result> Get_LisMepDate({String? ptnId}) async {
    var result = await patient_Repo.Get_LisMepDate({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': ptnId
    });
    return result;
  }

  Future<Result> Get_LisMepDateAllDate(String date) async {
    var result = await patient_Repo.Get_LisMepDateAllDate({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': 'string'
    });
    return result;
  }

  Future<Result> Get_ListPTN(
      {String? ptnName,
      String? ptnPhone,
      String? hirid,
      String? hirhid}) async {
    var result = await patient_Repo.Get_ListPTN({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {
        'ptnname': ptnName,
        'ptnphone': ptnPhone,
        'hirid': hirid,
        'hihrid': hirhid
      }
    });
    return result;
  }

  Future<Result> Get_ListPTNInDay_PhongMach() async {
    var result = await patient_Repo.Get_ListPTNInDay_PhongMach({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": "", "roles": ""},
      "typeServer": "",
      "dataBody": ""
    });
    return result;
  }

  Future<Result> Get_ListExServicebyUserName({required String exDate}) async {
    var result = await patient_Repo.Get_ListExServicebyUserName({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'typeServer': CommonConsts.FOMESCurrentType,
      'dataBody': exDate
    });
    return result;
  }

  Future<Result> Get_ListExSameServicebyUserName(
      {required String serid}) async {
    var result = await patient_Repo.Get_ListExSameServicebyUserName({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': serid
    });
    return result;
  }

  Future<Result> Mock_UserforPatient({required String ptnId}) async {
    var result = await patient_Repo.Mock_UserforPatient({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': Roles.Guest},
      'dataBody': ptnId
    });
    return result;
  }

  Future<Result> Check_AccountMapMobiFomes({required String idUser}) async {
    final storage = GetStorage();
    final _DCOMID_main = storage.read('DCOMID_main');
    if (_DCOMID_main != null) {
      var result = await patient_Repo.Check_AccountMapMobiFomes({
        "keyServer": CommonConsts.DCOMID_main,
        "infoUser": {'userName': '', 'roles': ''},
        "typeServer": _DCOMID_main['DCOM_type'],
        "dataBody": idUser
      });
      return result;
    } else {
      if (!CommonConsts.fomesApp) {
        var result = await patient_Repo.Check_AccountMapMobiFomes({
          "keyServer": CommonConsts.DCOMID_main,
          "infoUser": {'userName': '', 'roles': ''},
          "typeServer": 'FOMES',
          "dataBody": idUser
        });
        return result;
      }
    }

    return Result();
  }

  Future<Result> SendOTP({required String phone, String? username}) async {
    var result = await patient_Repo.SendOTP({
      'keyServer': CommonConsts.DCOMID_main,
      'infoUser': {'userName': username, 'roles': ''},
      'dataBody': phone
    });
    return result;
  }

  Future<Result> VerifyOTP(
      {required String phone,
      required String otp,
      required String hash}) async {
    var result = await patient_Repo.VerifyOTP({
      'keyServer': CommonConsts.DCOMID_main,
      'infoUser': {'userName': '', 'roles': ''},
      'dataBody': {"phone": phone, "otp": otp, "hash": hash}
    });
    return result;
  }

  Future<Result> UpdatePassword(
      {required String username, required String pass}) async {
    var result = await patient_Repo.UpdatePassword({
      'keyServer': CommonConsts.DCOMID_main,
      'infoUser': {'userName': username, 'roles': ''},
      'dataBody': pass
    });
    return result;
  }

  Future<Result> ActiveCount(
      {required String username, required String pass}) async {
    var result = await patient_Repo.ActiveCount({
      'keyServer': CommonConsts.DCOMID_main,
      'infoUser': {'userName': username, 'roles': ''},
      'dataBody': pass
    });
    return result;
  }

  // Future<Result> ActiveCreateAllAccount(
  //     {required String username,
  //     required String id,
  //     required String rolename}) async {
  //   var result = await patient_Repo.ActiveCreateAllAccount({
  //     "keyServer": CommonConsts.DCOMID_main,
  //     "infoUser": {"userName": username, "roles": ""},
  //     "dataBody": {"id": id, "roleName": rolename}
  //   });
  //   return result;
  // }

  Future<Result> Mock_AccountMobiWithAccountFomes(
      {required String idfomes}) async {
    var result = await patient_Repo.Mock_AccountMobiWithAccountFomes({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": idfomes
    });
    return result;
  }

  Future<Result> Get_ResultXNByRegid(
      {required String regId, bool? viewres}) async {
    var result = await patient_Repo.Get_ResultXNByRegid({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {"regid": regId, "viewres": viewres ?? false}
    });
    return result;
  }

  Future<Result> Get_ListServiceResultXNByRegid(
      {required String regId, bool? viewres}) async {
    var result = await patient_Repo.Get_ListServiceResultXNByRegid({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {"regid": regId, "viewres": viewres ?? false}
    });
    return result;
  }

  Future<Result> Get_ListServiceResultXNByRegid_Hir(
      {required String regId}) async {
    var result = await patient_Repo.Get_ListServiceResultXNByRegid_Hir({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {
        'regid': regId,
        'hirid': signCtrl.hirid.value,
        'hirhid': signCtrl.hirhid.value
      }
    });
    return result;
  }

  Future<Result> Get_ResultXNByRegidHir({required String regId}) async {
    var result = await patient_Repo.Get_ResultXNByRegidHir({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {
        'regid': regId,
        'hirid': signCtrl.hirid.value,
        'hirhid': signCtrl.hirhid.value
      }
    });
    return result;
  }

  Future<Result> Get_SameServiceResultXNByRegid(
      {required String servicecode}) async {
    var result = await patient_Repo.Get_SameServiceResultXNByRegid({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': servicecode
    });
    return result;
  }

  Future<Result> Get_ResultKinhLacByRegid(
      {required String regserid, required String regid}) async {
    var result = await patient_Repo.Get_ResultKinhLacByRegid({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': 'string'},
      'dataBody': {'regserid': regserid, 'regid': regid}
    });
    return result;
  }

  Future<Result> Get_ResultSameKinhLac({required String serid}) async {
    var result = await patient_Repo.Get_ResultSameKinhLac({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': 'string'},
      'dataBody': {'serid': serid}
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }

  Future<Result> Commit_ChiSoCoThe(
      {required dynamic date,
      required dynamic temper,
      required dynamic spO2,
      required dynamic breath,
      required dynamic height,
      required dynamic weight,
      required dynamic bmi,
      required dynamic pulse,
      required dynamic bloodpressure,
      required dynamic healthtype}) async {
    var result = await patient_Repo.Commit_ChiSoCoThe({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {
        'date': date,
        'ptnid': signCtrl.PTNID.value,
        'temper': temper ?? 0,
        'spO2': spO2 ?? 0,
        'breath': breath ?? 0,
        'height': height ?? 0,
        'weight': weight ?? 0,
        'bmi': bmi ?? 0,
        'pulse': pulse ?? 0,
        'bloodpressure': bloodpressure ?? '',
        'healthtype': healthtype ?? ''
      }
    });
    if (result.Succeeded) {
      return result;
    } else {
      result
        ..Succeeded = false
        ..Data = null;
      return result;
    }
  }

  Future<Result> Get_ChiSoCoThe({required String date}) async {
    var result = await patient_Repo.Get_ChiSoCoThe({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': date
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }

  Future<Result> Get_BoTamSoat() async {
    var result = await patient_Repo.Get_BoTamSoat({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': ''
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }

  Future<Result> Get_ChiTietBoTamSoat({required String kitid}) async {
    var result = await patient_Repo.Get_ChiTietBoTamSoat({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': kitid
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }

  Future<Result> Get_KetQuaXetNghiem(
      {required int pageIndex, required String kitid, int pagesize = 5}) async {
    var result = await patient_Repo.Get_KetQuaXetNghiem({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': {
        'pageIndex': pageIndex,
        'pageSize': pagesize,
        'kitid': kitid,
        'arrServicecode': ''
      }
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }

  Future<Result> Get_Sche002byUserDoctor() async {
    var result = await patient_Repo.Get_Sche002byUserDoctor({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': ''
    });
    return result;
  }

  Future<Result> Get_ListExDateByPTNID({required String ptnid}) async {
    var result = await patient_Repo.Get_ListExDateByPTNID({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      'dataBody': ptnid
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }

  Future<Result> Get_ListExServicebyPTNID(
      {required String ptnid, required String date}) async {
    var result = await patient_Repo.Get_ListExServicebyPTNID({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      "typeServer": CommonConsts.FOMESCurrentType,
      'dataBody': {'ptnid': ptnid, 'date': date}
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }

  Future<Result> Get_ResultSameKinhLacByPTNID(
      {required String ptnid, required String serid}) async {
    var result = await patient_Repo.Get_ResultSameKinhLacByPTNID({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': '', 'roles': ''},
      'dataBody': {'serid': serid, 'ptnid': ptnid}
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }

  Future<Result> Get_SameServiceResultXNByPTNID(
      {required String ptnid, required String servicecode}) async {
    var result = await patient_Repo.Get_SameServiceResultXNByPTNID({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': '', 'roles': ''},
      'dataBody': {'ptnid': ptnid, 'servicecode': servicecode}
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }

  Future<Result> Get_ListExSameServicebyPTNID(
      {required String ptnid, required String serid}) async {
    var result = await patient_Repo.Get_ListExSameServicebyPTNID({
      'keyServer': signCtrl.DCOMID.value,
      'infoUser': {'userName': '', 'roles': ''},
      'dataBody': {'ptnid': ptnid, 'serid': serid}
    });
    if (result.Succeeded) {
      return result;
    } else {
      result.Succeeded = false;
      result.Data = null;
      return result;
    }
  }
}
