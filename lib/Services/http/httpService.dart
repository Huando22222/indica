import 'package:dio/dio.dart';

abstract class htpp_service {
  void init();
  Future<Response> getRequest(
      {required String url, Map<String, dynamic>? query, String? token});

  Future<Response> postRequest(
      {required String url,
      dynamic body,
      Map<String, dynamic>? query,
      String? token});
}
