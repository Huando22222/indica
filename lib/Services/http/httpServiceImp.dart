import 'dart:convert';
import 'dart:developer';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/SignUp/SingUp_Controller.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:fomes_mobile/Services/http/httpService.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';

import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:get/get.dart' as Getx;

import 'package:get_storage/get_storage.dart';

class http_service_implement implements htpp_service {
  Dio _dio = new Dio();
  String curToken = '';
  @override
  Future<Response> getRequest(
      {required String url, Map<String, dynamic>? query, String? token}) async {
    Global_Controller gbl_c =
        Getx.Get.find(tag: CommonConsts.tag_MainGlobal_Controller);
    var res = await check();
    if (res == true) {
      Response response;
      if (token != null)
        _dio.options.headers["Authorization"] = "Bearer " + token;
      try {
        if (query != null) {
          response = await _dio.get(url, queryParameters: query);
        } else
          response = await _dio.get(url);
      } on DioError catch (e) {
        print(e.message);
        CommonConsts.showdismiss();
        gbl_c.isDisconnectServer.value = true;
        throw Exception(e.message);
      }
      gbl_c.isDisconnectServer.value = false;
      return response;
    } else {
      CommonConsts.showdismiss();
      if (gbl_c.isDisconnectServer.value = false)
        messageBox.show_nackbar(
            message: 'Mất kết nối với máy chủ',
            iconwarning: TypeIconWarning.Error);
      gbl_c.isDisconnectServer.value = true;

      return Response(
          requestOptions:
              RequestOptions(path: CommonConsts.NotConnectInternet));
    }
  }

  @override
  void init() {
    _dio = Dio(BaseOptions(
      baseUrl: urlBase.url_Base == '' ? urlBase.url_fomesapi : urlBase.url_Base,
      receiveDataWhenStatusError: true,
      connectTimeout: Duration(seconds: 30), // 2 minutes
      receiveTimeout: Duration(seconds: 30), // 2 minutes
    ));
    initialInterceptors();
  }

  @override
  Future<Response> postRequest(
      {required String url,
      dynamic body,
      Map<String, dynamic>? query,
      String? token}) async {
    Global_Controller gbl_c =
        Getx.Get.find(tag: CommonConsts.tag_MainGlobal_Controller);
    var res = await check();
    //_dio.options.headers.remove("Authorization");
    // _dio.options.method = 'POST';
    if (res == true) {
      if ((_dio.options.baseUrl != urlBase.url_Base) &&
          (urlBase.url_Base != '')) {
        _dio = Dio(BaseOptions(
          baseUrl:
              urlBase.url_Base == '' ? urlBase.url_fomesapi : urlBase.url_Base,
          receiveDataWhenStatusError: true,
          connectTimeout: Duration(seconds: 30), // 2 minutes
          receiveTimeout: Duration(seconds: 30),
        ));
      }
      Response response;
      if (token != null)
        _dio.options.headers["Authorization"] = "Bearer " + token;
      try {
        if (query != null) {
          response = await _dio.post(url, data: body, queryParameters: query);
        } else
          response = await _dio.post(url, data: body);
        gbl_c.isDisconnectServer.value = false;
        return response;
      } on DioError catch (err) {
        print(err.message);
        //check data match with data api
        CommonConsts.showdismiss();
        if (gbl_c.isDisconnectServer.value = false)
          messageBox.show_nackbar(
              message: 'Mất kết nối với máy chủ',
              iconwarning: TypeIconWarning.Error);
        gbl_c.isDisconnectServer.value = true;

        return Response(
            requestOptions:
                RequestOptions(data: 'Service Error', path: 'Service Error'));
        // throw Exception(err.message);
      }
    } else {
      CommonConsts.showdismiss();

      if (gbl_c.isDisconnectServer.value = false)
        messageBox.show_nackbar(
            message: 'Mất kết nối với máy chủ',
            iconwarning: TypeIconWarning.Error);
      gbl_c.isDisconnectServer.value = true;
      return Response(
          requestOptions:
              RequestOptions(path: CommonConsts.NotConnectInternet));
    }
  }

  initialInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (err, handler) async {
          String? error = err.response?.data.toString();
          log("errỏ in: ${err.requestOptions.uri} = ${err.requestOptions.data}");
          if ((error ?? '').contains("The token is expired")) {
            print('refreshtoken');
            bool res = await reFreshToken();
            if (res) {
              return handler.resolve(await _retry(err.requestOptions));
            }
          }
          CommonConsts.showdismiss();
          print(err.message);
          handler.next(err);
        },
        onRequest: (request, handler) {
          // print("${request.method} | ${request.path}");
          handler.next(request);
        },
        onResponse: (response, handler) {
          // print(
          //     "${response.statusCode} ${response.statusMessage} ${response.data}");
          handler.next(response);
        },
      ),
    );
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) {
    var storage = GetStorage();
    var infoLogin = storage.read('loginInfo');

    if (infoLogin != null) {
      requestOptions.headers["Authorization"] = "Bearer " + infoLogin['token'];
    }

    final option =
        Options(method: requestOptions.method, headers: requestOptions.headers);
    return _dio.request<dynamic>(requestOptions.path,
        data: requestOptions.data,
        queryParameters: requestOptions.queryParameters,
        options: option);
  }

  Future<bool> reFreshToken() async {
    try {
      Dio dio = new Dio();
      dio = Dio(BaseOptions(
        baseUrl:
            urlBase.url_Base == '' ? urlBase.url_fomesapi : urlBase.url_Base,
        receiveDataWhenStatusError: true,
        connectTimeout: Duration(seconds: 30), // 2 minutes
        receiveTimeout: Duration(seconds: 30),
      ));
      var storage = GetStorage();
      var infoLogin = storage.read('loginInfo');

      if (infoLogin != null) {
        if (infoLogin['username'].toString() != '') {
          Map infologin = {
            'userName': infoLogin['username'].toString(),
            'password': infoLogin['password'].toString()
          };
          Response response =
              await dio.post(urlBase.authenticate, data: jsonEncode(infologin));
          Result result = Result();
          if (response.requestOptions.path == CommonConsts.NotConnectInternet) {
            result.Succeeded = false;
            result.Message = response.requestOptions.path;
          } else {
            result = Result.fromJson(response.data);
          }
          if (result.Succeeded) {
            infoLogin['token'] = result.Data['jwToken'].toString();
            infoLogin['roles'] = result.Data['roles'];
            infoLogin['dateSign'] = DateTime.now().toString();

            bool sigInReg = Getx.Get.isRegistered<SignIn_Controller>();
            if (sigInReg) {
              SignIn_Controller sign = Getx.Get.find();
              sign.token.value = result.Data['jwToken'].toString();
              sign.Username.value = infoLogin['username'].toString();
              sign.DCOMID.value = infoLogin['DCOMID'].toString();
              // sign.ClinicName.value = infoLogin['ClinicName'].toString();
              sign.EMPID.value = infoLogin['EMPID'].toString();
              sign.humdeptid.value = infoLogin['humdeptid'].toString();
              sign.roles.value = infoLogin['roles'];
            }
            storage.remove('loginInfo');
            storage.write('loginInfo', infoLogin);
            print('refreshtoken:$infoLogin["token"]');
            return true;
          }
        } else {
          try {
            final SignIn_Controller sign = Getx.Get.find();
            if (sign.token == '') {
              if (!Getx.Get.isRegistered<SignUp_Controller>())
                Getx.Get.put(SignUp_Controller());
              SignUp_Controller signUp = Getx.Get.find();
              var res = await signUp.GetToken();
              sign.token.value = res;
            }
          } catch (e) {
            CommonConsts.showdismiss();
          }
        }
      }
    } catch (e) {
      print(e);
      CommonConsts.showdismiss();
      return false;
    }
    return false;
  }
}

Future<bool> check() async {
  var connectivityResults = await Connectivity().checkConnectivity();
  // Check if any of the connectivity results indicate an active connection
  return connectivityResults.contains(ConnectivityResult.mobile) ||
      connectivityResults.contains(ConnectivityResult.wifi);
}
