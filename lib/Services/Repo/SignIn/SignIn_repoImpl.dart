import 'dart:convert';

import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Services/Repo/SignIn/SignIn_repo.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:fomes_mobile/Services/http/httpServiceImp.dart';
import 'package:fomes_mobile/Services/http/httpService.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:get/get.dart';

class SignIn_repoImpl implements SignIn_repo {
  late htpp_service httpService;
  initSignIn() {
    httpService = Get.put(http_service_implement()); //dependency
    httpService.init();
  }

  @override
  Future<Result> login(Map<String, String> authenticate) async {
    var response = await httpService.postRequest(
        url: urlBase.authenticate, body: jsonEncode(authenticate));
    Result result = Result();
    if (response.requestOptions.path == CommonConsts.NotConnectInternet) {
      result.Succeeded = false;
      result.Message = response.requestOptions.path;
    } else {
      result = Result.fromJson(response.data);
    }
    return result;
  }
}
