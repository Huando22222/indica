import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
// import 'package:new_version/new_version.dart';

class CommonFunts {
  static Map<String, dynamic> convertTolowerAllkeys(Map<dynamic, dynamic> v) {
    Map<String, dynamic> newMap = new Map<String, dynamic>();
    for (String key in v.keys) {
      newMap[key.toLowerCase()] = v[key];
    }
    return newMap;
  }

  static Map<String, dynamic> _convertTolowerAllkeys(Map<String, dynamic> v) {
    Map<String, dynamic> newMap = new Map<String, dynamic>();
    for (String key in v.keys) {
      newMap[key.toLowerCase()] = v[key];
    }
    return newMap;
  }

  static DateTime stringToDateTime(String newPattern, String dateString) {
    return DateFormat(newPattern).parse(dateString);
  }

  static toStringDecimal(dynamic value) {
    return NumberFormat.decimalPattern().format(value);
  }

  static bool toBoolean(String str, [bool strict = false]) {
    if (strict == true) {
      return str == '1' || str == 'true';
    }
    return str != '0' && str != 'false' && str != '';
  }

  static toInt(dynamic value) {
    return int.tryParse(value) ?? 0;
  }

  static double toDouble(String value) {
    return double.tryParse(value) ?? 0;
  }

  double convertToDouble(dynamic value) {
    if (value == null)
      return 0;
    else if (value is double)
      return value;
    else {
      try {
        return double.parse(value);
      } catch (e) {
        return 0;
      }
    }
  }

  static String toDateTime(dynamic day, {String? formatDate}) {
    String rday = "";
    try {
      DateTime? dt = DateTime(2000);
      //print(day.runtimeType);
      if (day is DateTime) {
        dt = day;
      } else
        dt = DateTime.tryParse(day);
      rday = DateFormat(formatDate ?? 'dd/MM/yyyy').format(dt!).toString();
    } catch (e) {
      //var x = e;
    }
    return rday;
  }

  //convert dd/MM/yyyy to yyyy-MM-dd
  static String convertDateString(String day) {
    String rday =
        day.split('/')[2] + '-' + day.split('/')[1] + '-' + day.split('/')[0];
    return rday;
  }

  static String toTime(dynamic time, {String? formatDate}) {
    String rday = "";
    try {
      DateTime dtTmp = DateTime(2000, 1, 1, time['hours'], time['minutes']);

      //print(day.runtimeType);

      rday = DateFormat(formatDate ?? 'HH:mm').format(dtTmp).toString();
    } catch (e) {
      //var x = e;
    }
    return rday;
  }

  String toStringSche(String fTime, String tTime) {
    String day = fTime + ":" + tTime;
    return day;
  }

  bool validTimeFormat(String value) {
    final reg = RegExp(r"^[0-9][0-9]:[0-9][0-9]$");
    print(reg.allMatches(value).length);
    if (reg.allMatches(value).length == 0) {
      messageBox.show_nackbar(
          message: Text('$value không đúng định dạng giờ'),
          iconwarning: TypeIconWarning.warning);

      return false;
    }
    return true;
  }

  bool validDateFormat(String value) {
    final reg = RegExp(r"^[0-9][0-9]/[0-9][0-9]/[0-9][0-9][0-9][0-9]$");
    print(reg.allMatches(value).length);
    if (reg.allMatches(value).length == 0) {
      // messageBox.default_alert(
      //     title: keyLang.a_53_Thong_Bao.tr,
      //     Content: Text('$value khong dung dinh dang ngay'));
      messageBox.show_nackbar(
          message: Text('$value không đúng định dạng ngày'),
          iconwarning: TypeIconWarning.warning);
      return false;
    }
    return true;
  }

  Image imageFromBase64String(String base64String, {BoxFit? fit}) {
    return Image.memory(
      base64Decode(base64String),
      fit: fit,
    );
  }

  static Image imageFromBase64String_sta(String base64String, {BoxFit? fit}) {
    return Image.memory(
      base64Decode(base64String),
      fit: fit,
    );
  }

  String stringFromFile(File _image) {
    List<int> imageBytes = _image.readAsBytesSync();
    return base64Encode(imageBytes);
  }

  static List TolowerAllkeys(List listData) {
    return listData.map((e) => _convertTolowerAllkeys(e)).toList();
  }

  /// check if the string contains only numbers
  static bool isNumeric(String str) {
    RegExp _numeric = RegExp(r'^-?[0-9]+$');
    return _numeric.hasMatch(str);
  }

  static void checkVersion1(BuildContext context) async {
    // final newVs = NewVersion(
    //   iOSAppStoreCountry: 'VN',
    //   iOSId: CommonConsts.iOSId,
    //   androidId: CommonConsts.androidId,
    // );
    // newVs.showAlertIfNecessary(context: context);
    // try {
    //   final status = await newVs.getVersionStatus();
    //   if (status != null) {
    //     if (status.localVersion != status.storeVersion) {
    //       newVs.showUpdateDialog(
    //           context: context,
    //           versionStatus: status,
    //           dialogTitle: 'Cập nhật ứng dụng!',
    //           dismissButtonText: 'Để sau',
    //           dialogText:
    //               'Phiên bản hiện tại ${status.localVersion} phiên bản mới nhất ${status.storeVersion}',
    //           dismissAction: () {
    //             Get.back();
    //           },
    //           updateButtonText: 'Cập nhật');
    //     }
    //   }
    // } catch (e) {
    //   print(e);
    // }
  }

  // static Future<String> qrScan() async {
  //   var cameraStatus = await Permission.camera.status;
  //   if (cameraStatus.isGranted) {
  //     try {
  //       String? qData = await scanner.scan();
  //       return qData!;
  //     } catch (e) {
  //       messageBox.default_alert(
  //           title: 'Thông báo',
  //           Content: textTemplate(title: 'Mã QR không hợp lệ'));
  //     }
  //   } else {
  //     var isGrant = await Permission.camera.request();
  //     if (isGrant.isGranted) {
  //       try {
  //         String? qData = await scanner.scan();
  //         return qData!;
  //       } catch (e) {
  //         messageBox.default_alert(
  //             title: 'Thông báo',
  //             Content: textTemplate(title: 'Mã QR không hợp lệ'));
  //       }
  //     }
  //   }
  //   return 'Error';
  // }
}
