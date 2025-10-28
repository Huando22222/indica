import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Services/http/Result.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:get/get.dart' as Gx;
import 'package:get_storage/get_storage.dart';

//mechealth01
class chooseUrlView extends StatelessWidget {
  chooseUrlView({Key? key}) : super(key: key);

  getUrlBase() async {
    try {
      Dio dio = new Dio();
      dio = Dio(BaseOptions(
          baseUrl: urlBase
              .url_fomesapi, //ip máy chủ fomes máy dùng để lấy url máy chủ phòng khám
          receiveDataWhenStatusError: true,
          connectTimeout: Duration(seconds: 30), // 2 minutes
          receiveTimeout: Duration(seconds: 30)));
      Map data = {
        'keyServer': '',
        'infoUser': {'userName': '', 'roles': ''},
        'dataBody': CommonConsts.DCOMID_main
      };
      var enData = jsonEncode(data);
      Response response =
          await dio.post('/api/PhongKham/GetUrlBase', data: enData);
      Result result = Result();
      if (response.requestOptions.path == CommonConsts.NotConnectInternet) {
        result.Succeeded = false;
        result.Message = response.requestOptions.path;
      } else {
        result = Result.fromJson(response.data);
      }
      late String url = '';
      if (result.Succeeded) {
        var r = CommonFunts.convertTolowerAllkeys(result.Data);

        final storage = GetStorage();
        final url_Store = storage.read('url_Store');
        url = r['ipservice'].toString();
        if (url_Store == null) {
          if (url != '') {
            if (Gx.Get.arguments != null) {
              if (Gx.Get.arguments['toMain'] == true) {
                var storage = GetStorage();
                final url_Store = storage.read('url_Store');
                if (url_Store != null) {
                  storage.remove('url_Store');
                }
                storage.write('url_Store', {'url_Store': url});
                Gx.Get.offAllNamed(CusRouteName.mainPage);
                return;
              }
            }
            try {
              Gx.Get.back(result: url);
              return;
            } catch (e) {
              Gx.Get.back(result: '');
              return;
            }
          }
        }
        Gx.Get.back(result: url);
      } else
        Gx.Get.back(result: '');
    } catch (e) {
      if (Gx.Get.arguments != null) {
        if (Gx.Get.arguments['toMain'] == true) {
          var storage = GetStorage();
          final url_Store = storage.read('url_Store');
          if (url_Store == null) {
            storage.write('url_Store', {'url_Store': urlBase.url_fomesapi});
          }

          Gx.Get.offAllNamed(CusRouteName.mainPage);
          return;
        }
      } else {
        Gx.Get.back(result: '');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    getUrlBase();

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                  style: CommonConsts.buttonOutlineStyle.copyWith(
                      backgroundColor:
                          MaterialStateProperty.all(Colors.orange)),
                  onPressed: () {
                    if (Gx.Get.arguments != null) {
                      if (Gx.Get.arguments['toMain'] == true) {
                        var storage = GetStorage();
                        final url_Store = storage.read('url_Store');
                        if (url_Store == null) {
                          storage.write(
                              'url_Store', {'url_Store': urlBase.url_fomesapi});
                        }

                        Gx.Get.offAllNamed(CusRouteName.mainPage);
                      } else {
                        Gx.Get.back(result: '');
                      }
                    } else {
                      Gx.Get.back(result: '');
                    }
                  },
                  child: textTemplate(title: 'Đóng lại')),
              SizedBox(
                height: 20,
              ),
              textTemplate(title: 'Cấu hình kết nối!', fontsize: 20),
              CircularProgressIndicator(
                color: CommonConsts.prkColor,
              )
            ],
          ),
        ),
      ),
    );
  }
}
