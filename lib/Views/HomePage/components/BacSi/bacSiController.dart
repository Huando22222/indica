import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Services/Repo/BacSi/Doctor_repoImpl.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:get/get.dart';

class bacSiContrller extends GetxController {
  Doctor_repoImpl doctorRepo = Doctor_repoImpl();
  final SignIn_Controller signCtrl = Get.find();
  @override
  void onInit() {
    super.onInit();

    doctorRepo.initHtppService();
  }

  Future<Result> Commit_Consultant(
      {int? cslId, required String cslName}) async {
    Result result = await doctorRepo.Commit_Consultant({
      "keyServer": signCtrl.DCOMID.value,
      "dataBody": {"clsid": cslId ?? -1, "clsname": cslName}
    });
    return result;
  }

  Future<Result> Commit_DetailConsultant(
      {int? dclsid,
      int? clsId,
      required String cslName,
      String? dclssummary}) async {
    Result result = await doctorRepo.Commit_DetailConsultant({
      "keyServer": signCtrl.DCOMID.value,
      "dataBody": {
        "dclsid": dclsid ?? -1,
        "clsid": clsId ?? -1,
        "dclsname": cslName,
        "dclssummary": dclssummary
      }
    });
    return result;
  }

  Future<Result> Update_SummaryDoctor(String empid, String summary) async {
    Result result = await doctorRepo.Update_SummaryDoctor({
      "keyServer": signCtrl.DCOMID.value,
      "dataBody": {"empid": empid, "summary": summary.trim()}
    });
    return result;
  }

  Future<Result> Update_SummayConsultant(
      int dclsid, int clsid, String summary) async {
    Result result = await doctorRepo.Update_SummayConsultant({
      "keyServer": signCtrl.DCOMID.value,
      "dataBody": {"dclsid": dclsid, "clsid": clsid, "dclssummary": summary}
    });
    return result;
  }

  Future<Result> Get_ListDoctor() async {
    Result result = await doctorRepo.Get_ListDoctor(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": ""});
    return result;
  }

  Future<Result> Get_ListDoctor_PhongMach() async {
    Result result = await doctorRepo.Get_ListDoctor_PhongMach(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": ""});
    return result;
  }

  Future<Result> GetList_Consultant() async {
    Result result = await doctorRepo.GetList_Consultant(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": ""});
    return result;
  }

  Future<Result> GetList_DetailConsultant(String clsid) async {
    Result result = await doctorRepo.GetList_DetailConsultant({
      "keyServer": signCtrl.DCOMID.value,
      'infoUser': {'userName': signCtrl.Username.value, 'roles': ''},
      "dataBody": clsid
    });
    return result;
  }

  Future<Result> Delete_Consultant() async {
    Result result = await doctorRepo.Delete_Consultant(
        {"keyServer": signCtrl.DCOMID.value, "dataBody": ""});
    return result;
  }

  Future<Result> Delete_DetailConsultant(int dclsid, int clsid) async {
    Result result = await doctorRepo.Delete_DetailConsultant({
      "keyServer": signCtrl.DCOMID.value,
      "dataBody": {"dclsid": dclsid, "clsid": clsid}
    });
    return result;
  }
}
