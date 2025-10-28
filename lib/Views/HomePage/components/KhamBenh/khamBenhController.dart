import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Services/Repo/BacSi/Doctor_repoImpl.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:get/get.dart';

class khamBenhController extends GetxController {
  Doctor_repoImpl doctorRepo = Doctor_repoImpl();
  final SignIn_Controller signCtrl = Get.find();
  @override
  void onInit() {
    super.onInit();

    doctorRepo.initHtppService();
  }

  Future<Result> Get_ListREG001(
      {required String fDate, required String tDate}) async {
    Result result = await doctorRepo.Get_ListREG001({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {
        "userName": signCtrl.Username.value,
        "roles": signCtrl.roles.contains(Roles.Doctor)
            ? Roles.Doctor
            : signCtrl.roles[0]
      },
      "dataBody": {"fDate": fDate, "tDate": tDate}
    });
    return result;
  }

  Future<Result> Get_ListREG001_byDate({required String date}) async {
    Result result = await doctorRepo.Get_ListREG001_byDate({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {
        "userName": signCtrl.Username.value,
        "roles": signCtrl.roles.contains(Roles.Doctor)
            ? Roles.Doctor
            : signCtrl.roles[0]
      },
      "dataBody": date
    });
    return result;
  }

  Future<Result> Get_ListREG001_byPtnName({required String ptnname}) async {
    Result result = await doctorRepo.Get_ListREG001_byPtnName(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": ptnname});
    return result;
  }

  Future<Result> Get_REP001({required String regserId}) async {
    Result result = await doctorRepo.Get_REP001(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": regserId});
    return result;
  }

  Future<Result> Get_REP001_html({required String regserId}) async {
    Result result = await doctorRepo.Get_REP001_html(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": regserId});
    return result;
  }

  Future<Result> Get_ListREG002({required String regId}) async {
    Result result = await doctorRepo.Get_ListREG002(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": regId});
    return result;
  }

  Future<Result> Get_ListREG002ByPtnId({required String ptnId}) async {
    Result result = await doctorRepo.Get_ListREG002ByPtnId(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": ptnId});
    return result;
  }

  Future<Result> Get_ListREG004({int? numGet}) async {
    Result result = await doctorRepo.Get_ListREG004({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": "string"},
      "dataBody": numGet ?? 0
    });
    return result;
  }

  Future<Result> Get_LichDieuTri() async {
    Result result = await doctorRepo.Get_LichDieuTri(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": ""});
    return result;
  }

  Future<Result> Get_ChiTietLichDieuTri({required String ctrId}) async {
    Result result = await doctorRepo.Get_ChiTietLichDieuTri(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": ctrId});
    return result;
  }

  Future<Result> Get_MEP002() async {
    Result result = await doctorRepo.Get_MEP002(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": signCtrl.EMPID.value});
    return result;
  }

  Future<Result> Get_ListREG004Paging({required int pageindex}) async {
    Result result = await doctorRepo.Get_ListREG004Paging({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": {"pageIndex": pageindex, "pageSize": 5}
    });
    return result;
  }

  Future<Result> Get_ListREG002ByDateForDoctor({required String date}) async {
    Result result = await doctorRepo.Get_ListREG002ByDateForDoctor({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "typeserver": CommonConsts.FOMESCurrentType,
      "dataBody": date
    });
    return result;
  }

  Future<Result> Get_ListREG002ByNameForDoctor(
      {required String ptnName}) async {
    Result result = await doctorRepo.Get_ListREG002ByNameForDoctor({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "typeserver": CommonConsts.FOMESCurrentType,
      "dataBody": ptnName
    });
    return result;
  }

  Future<Result> Commit_Report(
      {required String regserid,
      required String rtype,
      required String cont_mobile,
      required String? infer_mobile}) async {
    Result result = await doctorRepo.Commit_Report({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": {
        "regserId": regserid,
        "rtype": rtype,
        "cont_mobile": cont_mobile,
        "infer_mobile": infer_mobile
      }
    });
    return result;
  }

  Future<Result> Get_ListMED002({
    required String mednamevn,
  }) async {
    Result result = await doctorRepo.Get_ListMED002({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": "", "roles": ""},
      "typeServer": CommonConsts.FOMESCurrentType,
      "dataBody": mednamevn
    });
    return result;
  }

  Future<Result> Commit_DonThuoc(
      {required String mepid,
      required String regid,
      required String ptnid,
      required String ptnname,
      required String mepreex,
      required String mepsymp,
      required String mepdiag,
      required String mepnote,
      required bool isSign,
      required int dayuse,
      required List<Map> lstthuoc}) async {
    Result result = await doctorRepo.Commit_DonThuoc({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": {
        "mepid": mepid,
        "regid": regid,
        "ptnid": ptnid,
        "ptnname": ptnname,
        "mepreex": mepreex,
        "mepsymp": mepsymp,
        "mepdiag": mepdiag,
        "mepnote": mepnote,
        "mstempid": signCtrl.EMPID.value,
        "isSign": isSign,
        "isregid": true,
        "dayuse": dayuse,
        "lstMep02": lstthuoc
      }
    });
    return result;
  }

  Future<Result> Commit_DonThuoc_PhongMach(
      {required String mepid,
      required String regid,
      required String ptnid,
      required String ptnname,
      required String mepreex,
      required String mepdiag,
      required String mepnote,
      required bool isSign,
      required int dayuse,
      required List<Map> lstthuoc}) async {
    Result result = await doctorRepo.Commit_DonThuoc_PhongMach({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": {
        "mepid": mepid,
        "regid": regid,
        "ptnid": ptnid,
        "ptnname": ptnname,
        "mepreex": mepreex,
        "mepsymp": null,
        "mepdiag": mepdiag,
        "mepnote": mepnote,
        "mstempid": signCtrl.EMPID.value,
        "isSign": isSign,
        "isregid": true,
        "dayuse": dayuse,
        "lstMep02": lstthuoc
      }
    });
    return result;
  }

  Future<Result> Get_ListMEP001({
    required String regid,
  }) async {
    Result result = await doctorRepo.Get_ListMEP001({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": regid
    });
    return result;
  }

  Future<Result> Get_ListMED002ByRegId({
    required String regid,
  }) async {
    Result result = await doctorRepo.Get_ListMED002ByRegId({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": regid
    });
    return result;
  }

  Future<Result> Get_ListMED002ByMEPID({
    required String mepid,
  }) async {
    Result result = await doctorRepo.Get_ListMED002ByMEPID({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": mepid
    });
    return result;
  }

  Future<Result> StopAccount() async {
    Result result = await doctorRepo.StopAccount({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "typeServer": "",
      "dataBody": signCtrl.Username.value
    });
    return result;
  }

  Future<Result> Get_Report({
    required String regserid,
  }) async {
    Result result = await doctorRepo.Get_Report({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": regserid
    });
    return result;
  }

  Future<Result> Delete_Mep({
    required String mepid,
  }) async {
    Result result = await doctorRepo.Delete_Mep({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": mepid
    });
    return result;
  }

  Future<Result> Get_PTN001({
    required String ptnname,
    required String regdate,
  }) async {
    Result result = await doctorRepo.Get_PTN001({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": {"ptnname": ptnname, "regdate": regdate}
    });
    return result;
  }

  Future<Result> Get_REG002ByRegserId({required String regserid}) async {
    Result result = await doctorRepo.Get_REG002ByRegserId({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": regserid
    });
    return result;
  }

  Future<Result> Get_ListMED002ByDate(
      {required String mepdate, String? ptnid}) async {
    Result result = await doctorRepo.Get_ListMED002ByDate({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": ptnid, "roles": ""},
      "typeServer": CommonConsts.FOMESCurrentType,
      "dataBody": mepdate
    });
    return result;
  }

  Future<Result> Get_ListMED002ByMEPID_ForView({required String mepid}) async {
    Result result = await doctorRepo.Get_ListMED002ByMEPID_ForView({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": mepid
    });
    return result;
  }

  Future<Result> Get_InfoPartner() async {
    Result result = await doctorRepo.Get_InfoPartner({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": ''
    });
    return result;
  }

  Future<Result> Get_Sche_HirByDate({required String exdate}) async {
    Result result = await doctorRepo.Get_Sche_HirByDate({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {
        "userName": signCtrl.Username.value,
        "roles": signCtrl.roles[0]
      },
      "dataBody": {
        "exdate": exdate,
        "hirid": signCtrl.hirid.value,
        "hirhid": signCtrl.hirhid.value
      }
    });
    return result;
  }

  Future<Result> Get_Sche_HirByByPtnName({required String ptnname}) async {
    Result result = await doctorRepo.Get_Sche_HirByByPtnName({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {
        "userName": signCtrl.Username.value,
        "roles": signCtrl.roles[0]
      },
      "dataBody": {
        "ptnname": ptnname,
        "hirid": signCtrl.hirid.value,
        "hirhid": signCtrl.hirhid.value
      }
    });
    return result;
  }

  Future<Result> Get_DoanhSoNhomDichVu(
      {required String fDate, required String tDate}) async {
    Result result = await doctorRepo.Get_DoanhSoNhomDichVu({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": {"fDate": fDate, "tDate": tDate}
    });
    return result;
  }

  Future<Result> Get_DoanhSoNhomThuoc(
      {required String fDate, required String tDate}) async {
    Result result = await doctorRepo.Get_DoanhSoNhomThuoc({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": {"fDate": fDate, "tDate": tDate}
    });
    return result;
  }

  Future<Result> Get_DoanhSoKhoaThucHien(
      {required String fDate, required String tDate}) async {
    Result result = await doctorRepo.Get_DoanhSoKhoaThucHien({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": {"fDate": fDate, "tDate": tDate}
    });
    return result;
  }

  Future<Result> Get_DoanhSoTongHop(
      {required String fDate, required String tDate}) async {
    Result result = await doctorRepo.Get_DoanhSoTongHop({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": "d"},
      "dataBody": {"fDate": fDate, "tDate": tDate}
    });
    return result;
  }

  Future<Result> Get_IdUser({String? username}) async {
    Result result = await doctorRepo.Get_IdUser({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {
        "userName": username ?? signCtrl.Username.value,
        "roles": ""
      },
      "dataBody": ''
    });
    return result;
  }

  Future<Result> Commit_TPI005(
      {required int dclsid, required double ratingscore}) async {
    Result result = await doctorRepo.Commit_TPI005({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ''},
      "dataBody": {
        "dclsid": dclsid,
        "userName": signCtrl.Username.value,
        "ratingscore": ratingscore.toInt()
      }
    });
    return result;
  }

  Future<Result> GetList_ContentConsultant({required int dclsid}) async {
    Result result = await doctorRepo.GetList_ContentConsultant({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": "string"},
      "dataBody": dclsid.toString()
    });
    return result;
  }

  Future<Result> Get_SerSignR2ByDateForDoctor({required String date}) async {
    Result result = await doctorRepo.Get_SerSignR2ByDateForDoctor({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": date
    });
    return result;
  }

  Future<Result> SerSign_Report(
      {required String regId,
      required String regserId,
      required int grptype,
      required bool issign}) async {
    Result result = await doctorRepo.SerSign_Report({
      "keyServer": signCtrl.DCOMID.value,
      "infoUser": {"userName": signCtrl.Username.value, "roles": ""},
      "dataBody": {
        "regId": regId,
        "regserId": regserId,
        "grpType": grptype,
        "isSign": issign
      }
    });
    return result;
  }
}
