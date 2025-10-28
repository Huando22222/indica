import 'dart:convert';
import 'package:fomes_mobile/Services/http/httpServiceImp.dart';
import 'package:fomes_mobile/Services/http/httpService.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:get/get.dart';
import '/Controllers/SigIn/SignIn_Controller.dart';
import '/Services/Repo/Patient/Patient_repo.dart';
import '/Services/http/Result.dart';

class Patient_repoImpl extends Patient_repo {
  late htpp_service _httpService;
  void initHtppService() {
    _httpService = Get.put(http_service_implement()); //dependency
    _httpService.init();
  }

  @override
  Future<Result> Get_InfoPatient(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_InfoPatient,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_Sche002byUserName(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_Sche002byUserName,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListExDate(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListExDate,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListExServicebyUserName(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListExServicebyUserName,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListExSameServicebyUserName(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListExSameServicebyUserName,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ResultXNByRegid(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ResultXNByRegid,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListServiceResultXNByRegid(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListServiceResultXNByRegid,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_SameServiceResultXNByRegid(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_SameServiceResultXNByRegid,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ResultKinhLacByRegid(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ResultKinhLacByRegid,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ResultSameKinhLac(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ResultSameKinhLac,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Commit_ChiSoCoThe(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Commit_ChiSoCoThe,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ChiSoCoThe(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ChiSoCoThe,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_BoTamSoat(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_SER011,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ChiTietBoTamSoat(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_TES002,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_KetQuaXetNghiem(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_LAB001,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_Sche002byUserDoctor(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_Sche002byUserDoctor,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result();
    if (respone.data != null) result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListExDateByPTNID(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListExDateByPTNID,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListExServicebyPTNID(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListExServicebyPTNID,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ResultSameKinhLacByPTNID(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ResultSameKinhLacByPTNID,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_SameServiceResultXNByPTNID(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_SameServiceResultXNByPTNID,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListExSameServicebyPTNID(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListExSameServicebyPTNID,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_LisMepDate(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_LisMepDate,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_LisMepDateAllDate(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_LisMepDateAllDate,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListPTN(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListPTN,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Mock_UserforPatient(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Mock_UserforPatient,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListServiceResultXNByRegid_Hir(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListServiceResultXNByRegid_Hir,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ResultXNByRegidHir(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ResultXNByRegidHir,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Check_AccountMapMobiFomes(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Check_AccountMapMobiFomes,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> SendOTP(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.SendOTP,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> VerifyOTP(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.VerifyOTP,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> UpdatePassword(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.UpdatePassword,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> ActiveCount(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.ActiveCount,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  // @override
  // Future<Result> ActiveCreateAllAccount(Map<String, dynamic> body) async {
  //   SignIn_Controller sigIn = Get.find();
  //   var respone = await _httpService.postRequest(
  //       url: urlBase.ActiveCreateAllAccount,
  //       body: jsonEncode(body),
  //       //query: query,
  //       token: sigIn.token.value);
  //   var result = Result.fromJson(respone.data);
  //   return result;
  // }

  @override
  Future<Result> Mock_AccountMobiWithAccountFomes(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Mock_AccountMobiWithAccountFomes,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ListPTNInDay_PhongMach(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ListPTNInDay_PhongMach,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }
}
