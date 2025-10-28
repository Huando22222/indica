import 'dart:convert';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Services/Repo/BacSi/Doctor_repo.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:fomes_mobile/Services/http/httpServiceImp.dart';
import 'package:fomes_mobile/Services/http/httpService.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:get/get.dart';

class Doctor_repoImpl extends Doctor_repo {
  late htpp_service _httpService;
  initHtppService() {
    _httpService = Get.put(http_service_implement()); //dependency
    _httpService.init();
  }

  @override
  Future<Result> Commit_Consultant(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Commit_Consultant,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Commit_DetailConsultant(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Commit_DetailConsultant,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Delete_Consultant(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Delete_Consultant,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Delete_DetailConsultant(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Delete_DetailConsultant,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  Future<Result> Get_ListDoctor(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListDoctor,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Update_SummaryDoctor(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Update_SummaryDoctor,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Update_SummayConsultant(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Update_SummayConsultant,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> GetList_Consultant(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.GetList_Consultant,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> GetList_DetailConsultant(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.GetList_DetailConsultant,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ChiTietLichDieuTri(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ChiTietLichDieuTri,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_LichDieuTri(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_LichDieuTri,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListREG001(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListREG001,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListREG002(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListREG002,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_REP001(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_REP001,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_REP001_html(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_REP001_html,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListREG001_byDate(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListREG001_byDate,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListREG001_byPtnName(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListREG001_byPtnName,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListREG004(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListREG004,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_MEP002(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_MEP002,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListREG002ByPtnId(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListREG002ByPtnId,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListREG004Paging(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListREG004Paging,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListREG002ByDateForDoctor(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListREG002ByDateForDoctor,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListREG002ByNameForDoctor(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListREG002ByNameForDoctor,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Commit_Report(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Commit_Report,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListMED002(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListMED002,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Commit_DonThuoc(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Commit_DonThuoc,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListMEP001(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListMEP001,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListMED002ByRegId(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListMED002ByRegId,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListMED002ByMEPID(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListMED002ByMEPID,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_Report(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_Report,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Delete_Mep(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Delete_Mep,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_PTN001(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_PTN001,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_REG002ByRegserId(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_REG002ByRegserId,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListMED002ByDate(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListMED002ByDate,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListMED002ByMEPID_ForView(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListMED002ByMEPID_ForView,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_InfoPartner(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_InfoPartner,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_Sche_HirByDate(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_Sche_HirByDate,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_Sche_HirByByPtnName(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_Sche_HirByByPtnName,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_DoanhSoKhoaThucHien(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_DoanhSoKhoaThucHien,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_DoanhSoNhomDichVu(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_DoanhSoNhomDichVu,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_DoanhSoNhomThuoc(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_DoanhSoNhomThuoc,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_DoanhSoTongHop(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_DoanhSoTongHop,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_IdUser(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_IdUser,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Commit_TPI005(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Commit_TPI005,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> GetList_ContentConsultant(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.GetList_ContentConsultant,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_SerSignR2ByDateForDoctor(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_SerSignR2ByDateForDoctor,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> SerSign_Report(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.SerSign_Report,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListDoctor_PhongMach(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListDoctor_PhongMach,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Commit_DonThuoc_PhongMach(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Commit_DonThuoc_PhongMach,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> StopAccount(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.StopAccount,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }
}
