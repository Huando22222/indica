import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Models/IdUser/infoRegister.dart';
import 'package:fomes_mobile/Services/Repo/SignUp/SignUp_repo.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:fomes_mobile/Services/http/httpServiceImp.dart';
import 'package:fomes_mobile/Services/http/httpService.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:get/get.dart';

class SignUp_repoImpl implements SignUp_Repo {
  late htpp_service httpService;
  initSignUp() {
    httpService = Get.put(http_service_implement()); //dependency
    httpService.init();
  }

  @override
  Future<Result> register_fomes(infoRegister info) async {
    Result result = Result();
    var response = await httpService.postRequest(
        url: urlBase.register_fomes, body: info.toJson());
    if (response.requestOptions.path == CommonConsts.NotConnectInternet) {
      result.Succeeded = false;
      result.Message = response.requestOptions.path;
    } else {
      result = Result.fromJson(response.data);
    }
    return result;
  }

  @override
  Future<Result> GenerateJWToken_NotSignIn() async {
    Result result = Result();
    try {
      var response = await httpService.postRequest(
          url: urlBase.GenerateJWToken_NotSignIn, body: '');
      if (response.requestOptions.path == CommonConsts.NotConnectInternet) {
        result.Succeeded = false;
        result.Message = response.requestOptions.path;
      } else {
        result = Result.fromJson(response.data);
        return result;
      }
    } catch (e) {}
    result.Data = null;
    result.Succeeded = false;
    return result;
  }
}
