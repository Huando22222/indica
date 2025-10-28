// import 'dart:convert';
// import 'dart:io';
// import 'dart:math';
// import 'dart:typed_data';
// import 'package:flutter/cupertino.dart';
// import 'package:fomes_phacmacy/global/global_variable.dart';
// import 'package:intl/intl.dart';
// import 'package:image/image.dart' as IMG;

// int toInt(dynamic value) {
//   if (value == null) return 0;
//   if (value is String) {
//     if (value.isEmpty) return 0;
//     value = value.replaceAll(',', '');
//     return int.parse(value);
//   } else {
//     return value;
//   }
// }

// double toDouble(dynamic value) {
//   if (value is String) {
//     if (value == null || value.isEmpty) return 0;
//     value = value.replaceAll(',', '');
//     return double.parse(value);
//   } else if (value is int) {
//     return 0.0 + value;
//   } else {
//     return value;
//   }
// }

// // ignore: missing_return
// bool toBool(dynamic value) {
//   if (value is bool) {
//     if (value == null) return false;
//     return value;
//   } else if (value is String) {
//     value = value.toLowerCase();
//     if (value == null || value.isEmpty || value == '0' || value == 'false')
//       return false;
//     else if (value == '1' || value == 'true') return true;
//   } else {
//     return false;
//   }
// }

// // ignore: missing_return
// String toDate(dynamic value) {
//   if (value == null || value.toString().isEmpty)
//     return DateFormat(sDateFormat).format(DateTime.now());
//   else if (value is DateTime)
//     return DateFormat(sDateFormat).format(value);
//   else if (value is String) {
//     //01/01/2022 - 2022/01/20
//     List<String> lst = value.split('/');
//     String sDate = '';
//     if (value.startsWith('/', 2)) {
//       sDate += lst[2] + '-';
//       sDate += lst[1] + '-';
//       sDate += lst[0];
//     }
//     DateTime tmpDate = DateTime.parse(sDate);
//     return DateFormat(sDateFormat).format(tmpDate);
//   } else {
//     DateTime tmpDate = new DateFormat("yyyy-MM-dd hh:mm:ss").parse(value);
//     return DateFormat(sDateFormat).format(tmpDate);
//   }
// }

// // ignore: missing_return
// String toDateSQL(dynamic value) {
//   if (value == null || value.toString().isEmpty)
//     return DateFormat("yyyy-MM-dd").format(DateTime.now());
//   else if (value is DateTime)
//     return DateFormat("yyyy-MM-dd").format(value);
//   else if (value is String) {
//     //01/01/2022 - 2022/01/20
//     List<String> lst = value.split('/');
//     String sDate = '';
//     if (value.startsWith('/', 2)) {
//       sDate += lst[2] + '-';
//       sDate += lst[1] + '-';
//       sDate += lst[0];
//     }
//     return sDate;
//   } else {
//     DateTime tmpDate = new DateFormat("yyyy-MM-dd hh:mm:ss").parse(value);
//     return DateFormat("yyyy-MM-dd").format(tmpDate);
//   }
// }

// String getJS(dynamic value) {
//   if (value == null || value.isEmpty) return '';
//   return value.toString();
// }

// String getSpace(dynamic value) {
//   if (value == null || value.isEmpty) return ' ';
//   return value.toString();
// }

// bool isNull(dynamic value) {
//   if (value is String)
//     return (value == null || value.isEmpty);
//   else
//     return (value == null);
// }

// Image imageFromBase64String(String base64String) {
//   return Image.memory(base64Decode(base64String));
// }

// Uint8List resizeImage(Uint8List data, int targetWidth, int targetHeight) {
//   Uint8List resizedData = data;
//   IMG.Image img = IMG.decodeImage(data);
//   IMG.Image resized =
//       IMG.copyResize(img, width: targetWidth, height: targetHeight);
//   resizedData = IMG.encodeJpg(resized);
//   return resizedData;
// }

// String stringFromFile(File _image) {
//   List<int> imageBytes = _image.readAsBytesSync();
//   return base64Encode(imageBytes);
// }

// class MathHelper {
//   static double toRadian(double degree) => degree * pi / 180;

//   static double lerp(double start, double end, double percent) {
//     return (start + percent * (end - start));
//   }

//   static double calcVAT(dynamic value, dynamic vat) {
//     double p = toDouble(value);
//     int v = toInt(vat);
//     return (p * v) / 100;
//   }

//   static double calcTotalVAT(dynamic value, dynamic vat) {
//     double p = toDouble(value);
//     int v = toInt(vat);
//     return v > 0 ? p + ((p * v) / 100) : p;
//   }

//   static double calcTotalSale(
//       dynamic value, dynamic price, dynamic exsale, dynamic exsalem) {
//     double qty = toDouble(value);
//     double p = toDouble(price);
//     int sale = toInt(exsale);
//     double salem = toDouble(exsalem);

//     double decTOTAL = qty * p;
//     if (sale <= 0 && salem <= 0) return decTOTAL;
//     if (sale > 0) decTOTAL = decTOTAL - (decTOTAL * sale / 100);
//     if (salem > 0) decTOTAL = (decTOTAL < salem) ? 0 : decTOTAL - salem;
//     return decTOTAL;
//   }

//   static int setMaxInt(dynamic value, int nmax) {
//     int vl = 0;
//     if (value is int) {
//       if (nmax < value) return nmax;
//     } else if (value is String) {
//       vl = toInt(value);
//       if (nmax < vl) return nmax;
//     }
//     return vl;
//   }

//   static const _locale = 'en';
//   static String formatNumber(dynamic s, bool bDot) {
//     if (isNull(s)) return '0';
//     String sValue = '';
//     if (s is int)
//       sValue = s.toString();
//     else
//       sValue = s.toString().replaceAll(',', '');
//     if (sValue == '0.0') return bDot ? sValue : '0';
//     if (sValue.length <= 3) return sValue;
//     if (sValue.contains('.')) {
//       var ar = sValue.split('.');
//       //if (ar[0].length <= 3) return s;

//       if (!bDot) {
//         return NumberFormat.decimalPattern(_locale)
//             .format(toDouble(ar[0]).round());
//       } else {
//         String v1 =
//             NumberFormat.decimalPattern(_locale).format(toDouble(ar[0]));
//         return v1 + "." + ar[1];
//       }
//     }
//     return NumberFormat.decimalPattern(_locale).format(toDouble(sValue));
//   }

//   static bool isNullOrEmpty(dynamic value) => value == '' || value == null;

//   static List<double> getRatioMoney(dynamic value) {
//     double nMax = 0;
//     double nMin = 0;
//     for (var item in value) {
//       if (item.nValue < nMin) nMin = item.nValue;
//       if (nMax < item.nValue) nMax = item.nValue;
//     }
//     List<double> list = [];
//     double nRatio = 1;
//     if (nMin > 1000) nRatio = 1000;
//     list.add(nRatio);
//     nMax = nMax / nRatio;
//     nRatio = 50;
//     nMin = 10;
//     while (true) {
//       if (nMax < nRatio) {
//         list.add(nMin);
//         break;
//       }
//       nRatio *= 2;
//       nMin *= 2;
//     }
//     return list;
//   }
// }
