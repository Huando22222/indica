import 'package:flutter/material.dart';

panelFuntion({double? witdh, double? height, required Widget child}) {
  double opacityShadow = 0.07;
  double blurRadius = 1.0;
  double spreadRadius = 1.0;
  return Container(
    decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        shape: BoxShape.rectangle,
        // borderRadius: BorderRadius.only(
        //     topLeft: Radius.circular(80), topRight: Radius.circular(80)),
        gradient: LinearGradient(colors: [
          Colors.purpleAccent.withOpacity(0.15),
          Colors.lightBlueAccent.withOpacity(0.1),
          Colors.purpleAccent.withOpacity(0.3),
        ], begin: Alignment.topCenter, end: Alignment.bottomRight),
        borderRadius: BorderRadius.all(Radius.circular(15.0)),
        boxShadow: [
          BoxShadow(
              color: Colors.lightBlue.withOpacity(opacityShadow),
              blurRadius: blurRadius,
              spreadRadius: spreadRadius,
              offset: Offset(2, 0)),
          BoxShadow(
              color: Colors.lightBlue.withOpacity(opacityShadow),
              blurRadius: blurRadius,
              spreadRadius: spreadRadius,
              offset: Offset(-2, 0)),
          BoxShadow(
              color: Colors.lightBlue.withOpacity(opacityShadow),
              blurRadius: blurRadius,
              spreadRadius: spreadRadius,
              offset: Offset(0, -2)),
          BoxShadow(
              color: Colors.lightBlue.withOpacity(opacityShadow),
              blurRadius: blurRadius,
              spreadRadius: spreadRadius,
              offset: Offset(0, 2))
        ]),
    width: witdh ?? null,
    height: height ?? null,
    child: child,
  );
}
