import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/SignUp/SingUp_Controller.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';

import 'package:get/get.dart' as Getx;

class httpServiceImp_background {
  Dio _dio = new Dio();
  String curToken = '';
  Map infoLogin = {};

  Future<Response> getRequest(
      {required String url, Map<String, dynamic>? query}) async {
    var res = await check();
    if (res == true) {
      Response response;
      if (curToken != '')
        _dio.options.headers["Authorization"] = "Bearer " + curToken;
      try {
        if (query != null) {
          response = await _dio.get(url, queryParameters: query);
        } else
          response = await _dio.get(url);
      } on DioError catch (e) {
        print(e.message);
        CommonConsts.showdismiss();

        throw Exception(e.message);
      }

      return response;
    } else {
      CommonConsts.showdismiss();

      return Response(
          requestOptions:
              RequestOptions(path: CommonConsts.NotConnectInternet));
    }
  }

  void init() {
    _dio = Dio(BaseOptions(
      baseUrl: urlBase.url_Base == '' ? urlBase.url_fomesapi : urlBase.url_Base,
      receiveDataWhenStatusError: true,
      connectTimeout: Duration(seconds: 30), // 2 minutes
      receiveTimeout: Duration(seconds: 30), // 2 minutes
    ));
    initialInterceptors();
  }

  void dispose() {
    try {
      _dio.close();
      curToken = '';
      //infoLogin.clear();
    } catch (e) {
      print(e);
    }
  }

  Future<Response> postRequest({
    required String url,
    dynamic body,
    Map<String, dynamic>? query,
  }) async {
    var res = await check();
    //_dio.options.headers.remove("Authorization");
    // _dio.options.method = 'POST';
    if (res == true) {
      Response response;
      if (curToken != '')
        _dio.options.headers["Authorization"] = "Bearer " + curToken;
      try {
        if (query != null) {
          response = await _dio.post(url, data: body, queryParameters: query);
        } else
          response = await _dio.post(url, data: body);

        return response;
      } on DioError catch (err) {
        print(err.message);
        //check data match with data api
        CommonConsts.showdismiss();

        return Response(
            requestOptions:
                RequestOptions(data: 'Service Error', path: 'Service Error'));
        // throw Exception(err.message);
      }
    } else {
      CommonConsts.showdismiss();

      return Response(
          requestOptions:
              RequestOptions(path: CommonConsts.NotConnectInternet));
    }
  }

  initialInterceptors() {
    _dio.interceptors.add(InterceptorsWrapper(onError: (err, handler) async {
      String? error = err.response?.data.toString();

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
    }, onRequest: (request, handler) {
      // print("${request.method} | ${request.path}");
      handler.next(request);
    }, onResponse: (response, handler) {
      // print(
      //     "${response.statusCode} ${response.statusMessage} ${response.data}");
      handler.next(response);
    }));
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) {
    // var storage = GetStorage();
    // var infoLogin = storage.read('loginInfo');

    // if (infoLogin != null)
    {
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

      // if (infoLogin != null)
      {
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

  Future<Result> Call_Request(
      {required String userId, required String dicomId}) async {
    var result = Result();
    var response = await postRequest(url: urlBase.Call_Request, body: {
      "keyServer": dicomId,
      "infoUser": {"userName": "", "roles": ""},
      "dataBody": userId
    });
    result = Result.fromJson(response.data);
    return result;
  }

  Future<Result> Get_Data({required String url, required Map body}) async {
    var result = Result();
    var response = await postRequest(url: urlBase.Get_Notifi, body: body);
    result = Result.fromJson(response.data);
    return result;
  }

  Future<Result> Get_Notifi(
      {required String dicomId,
      required String username,
      required String roles}) async {
    var result = Result();
    var response = await postRequest(url: urlBase.Get_Notifi, body: {
      "keyServer": dicomId,
      "infoUser": {"userName": username, "roles": roles},
      "dataBody": ""
    });
    result = Result.fromJson(response.data);
    return result;
  }

  Future<Result> Insert_Notifi02(
      {required String dicomId,
      required String id_recive,
      required String id}) async {
    var result = Result();
    var response = await postRequest(url: urlBase.Insert_Notifi02, body: {
      "keyServer": dicomId,
      "infoUser": {"userName": "", "roles": ""},
      "dataBody": {"id": id, "iD_RECIVE": id_recive}
    });
    result = Result.fromJson(response.data);
    return result;
  }
}

Future<bool> check() async {
  var connectivityResults = await Connectivity().checkConnectivity();
  // Check if any of the connectivity results indicate an active connection
  return connectivityResults.contains(ConnectivityResult.mobile) ||
      connectivityResults.contains(ConnectivityResult.wifi);
}
