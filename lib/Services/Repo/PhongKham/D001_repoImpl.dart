import 'dart:convert';

import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:fomes_mobile/Services/http/httpServiceImp.dart';
import 'package:fomes_mobile/Services/http/httpService.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:get/get.dart';

import 'D001_repo.dart';

class D001_repoImpl extends D001_repo {
  late htpp_service _httpService;
  initHtppService() {
    _httpService = Get.put(http_service_implement()); //dependency
    _httpService.init();
  }

  @override
  Future<Result> Update_INTRODUCE(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.update_Introduce,
        body: jsonEncode(body),
        //query: query,
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_INTRODUCE(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    if (sigIn.token.value != '') {
      var response = await _httpService.postRequest(
          url: urlBase.Get_Introduce, body: body, token: sigIn.token.value);
      var result = Result.fromJson(response.data);
      return result;
    }
    var result = Result();
    result.Succeeded = false;
    return result;
  }

  @override
  Future<Result> Get_listShce(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ListSche, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Update_listShce(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Update_Sche, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Delete_ScheById(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Delete_ScheById, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Update_ScheById(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Update_ScheById, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_DayOff(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_DayOffDoctor, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Insert_DayOff(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Insert_DayOffDoctor, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Insert_Sche002(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Insert_Sche002, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ListClinic(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ListClinic, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_InfoDoctor(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_InfoDoctor, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ListGrp_Service(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ListGrp_Service, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ListSem001(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ListSem001, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ListSem002(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ListSem002, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ListService(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ListService, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Insert_ImageClinic(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Insert_ImageClinic, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Insert_MultiImageClinic(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Insert_MultiImage, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ListImage(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    if (sigIn.token.value != '') {
      var response = await _httpService.postRequest(
          url: urlBase.Get_ListImage, body: body, token: sigIn.token.value);
      var result = Result.fromJson(response.data);
      return result;
    }
    var res = Result();
    res.Succeeded = false;
    return res;
  }

  @override
  Future<Result> Delete_ImageClinic(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Delete_ImageClinic, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_DayOffClinic(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_DayOffClinic, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ScheClinic(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ScheClinic, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Insert_DayOffClinic(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Insert_DayOffClinic, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Insert_ScheClinic(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Insert_ScheClinic, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Delete_ScheByDay(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Delete_ScheByDay, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Delete_ScheClinicByDay(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Delete_ScheClinicByDay,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Delete_ScheClinicById(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Delete_ScheClinicById,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Update_ScheClinicById(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Update_ScheClinicById,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ListServiceByName(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ListServiceByName,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ListSem001ByName(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ListSem001ByName,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_L002(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_L002, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_L003(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_L003, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_L004(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_L004, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_Roles(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_Roles, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Update_NoteImage(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Update_NoteImage, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Update_Sche002(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Update_Sche002, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> DelLogic_Sche002(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.DelLogic_Sche002, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_Sche002(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_Sche002, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Commit_IdUserInfo(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Commit_IdUserInfo, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_IdUserInfo(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_IdUserInfo, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_InfoDoctorFromFomesServer(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_InfoDoctorFromFomesServer,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_InfoPatientFromFomesServer(
      Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_InfoPatientFromFomesServer,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Insert_IdUserServers_Roles(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Insert_IdUserServers_Roles,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Insert_FeedBackTopic(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Insert_FeedBackTopic,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_Feedback(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_Feedback, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Insert_Conversation(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Insert_FeedBackTopic,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_FeedbackForDoctor(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_FeedbackForDoctor,
        body: body,
        token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> GetLatLngD001(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.GetLatLngD001, body: body, token: sigIn.token.value);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Get_ListAllClinicManageByFomes() async {
    // SignIn_Controller sigIn = Get.find();
    var response = await _httpService.postRequest(
        url: urlBase.Get_ListAllClinicManageByFomes, body: null, token: null);
    var result = Result.fromJson(response.data);
    return result;
  }

  @override
  Future<Result> Check_ExistAccountInServer(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Check_ExistAccountInServer,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }

  @override
  Future<Result> Get_ChietKhau(Map<String, dynamic> body) async {
    SignIn_Controller sigIn = Get.find();
    var respone = await _httpService.postRequest(
        url: urlBase.Get_ChietKhau,
        body: jsonEncode(body),
        token: sigIn.token.value);
    var result = Result.fromJson(respone.data);
    return result;
  }
}
