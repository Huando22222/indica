import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget headerBar(
    {double? height,
    BoxDecoration? boxDecoration,
    required Text lable,
    Icon? icon,
    Widget? leftIcon,
    Widget? rightIcon,
    BuildContext? context,
    bool? closeIconRight,
    bool? backIconLeft,
    Color? colorIcon}) {
  return Container(
    height: height ?? 40,
    decoration: boxDecoration ?? BoxDecoration(color: Colors.blue),
    child: Row(
      children: [
        Visibility(
            visible: backIconLeft ?? false,
            child: Icon(
              Icons.arrow_back_sharp,
              color: colorIcon ?? Colors.blue,
            )),
        Visibility(
            visible: leftIcon == null ? false : true,
            child: leftIcon ?? Container()),
        Expanded(child: Center(child: lable)),
        Visibility(
          visible: icon == null ? false : true,
          child: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: icon ?? rightIcon ?? Icon(Icons.disabled_by_default),
          ),
        ),
        Visibility(
          visible: rightIcon == null ? false : true,
          child: rightIcon ?? Container(),
        ),
        Visibility(
            visible: closeIconRight ?? false,
            child: InkWell(
              onTap: () => Get.back(),
              child: Icon(
                Icons.disabled_by_default,
                color: colorIcon ?? Colors.blue,
              ),
            )),
      ],
    ),
  );
}
