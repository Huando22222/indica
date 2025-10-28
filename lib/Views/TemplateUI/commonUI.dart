import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

Widget wg_trailingDetail(
    {Color? color,
    String? detailText,
    double? witdth = 80,
    Function()? onTap,
    Icon? icon}) {
  return SizedBox(
      width: witdth ?? 80,
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              detailText ?? 'Chi tiết',
              style:
                  CommonConsts.TextStyle_Font01_Regular.copyWith(color: color),
            ),
            icon ??
                Icon(
                  Icons.list_rounded,
                  color: color,
                ),
          ],
        ),
      ));
}

Widget txt_Find(
    {String? hintText,
    required TextEditingController controller,
    double? witdh,
    TextInputType? keyboardType,
    Function()? onPressed}) {
  return SizedBox(
    height: 40,
    width: witdh ?? (Get.width * 0.9),
    child: TextField(
      keyboardType: keyboardType,
      controller: controller,
      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
          color: CommonConsts.prkColor, fontSize: 15),
      //
      //maxLength: 5,
      decoration: InputDecoration(
        counterText: '',
        hintText: hintText ?? '',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Colors.blue),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Colors.blue),
        ),
        fillColor: Colors.white,
        filled: true,
        suffix: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.only(top: 18.0),
            child: Icon(
              FontAwesomeIcons.searchengin,
              color: Colors.blue,
            ),
          ),
        ),
      ),
      textAlign: TextAlign.start,
    ),
  );
}

Widget txt_Input(
    {String? hintText,
    required TextEditingController controller,
    double? witdh,
    TextInputType? keyboardType,
    int? maxline,
    Function()? onPressed}) {
  return SizedBox(
    height: 60,
    width: witdh ?? (Get.width * 0.9),
    child: TextField(
      keyboardType: keyboardType,
      controller: controller,
      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
          color: CommonConsts.prkColor, fontSize: 15),
      decoration: InputDecoration(
        counterText: '',
        //hintText: hintText ?? '',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Colors.blue),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: Colors.blue),
        ),
        fillColor: Colors.white,
        filled: true,
      ),
      textAlign: TextAlign.start,
      maxLines: null,
    ),
  );
}
