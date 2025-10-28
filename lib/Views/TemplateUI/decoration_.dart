import 'package:flutter/material.dart';

class decoration_ {
  static decorRectangle(Color color) {
    return BoxDecoration(
        color: color,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1.0,
              spreadRadius: 2,
              offset: Offset(0, 2)),
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1.0,
              spreadRadius: 2,
              offset: Offset(2, 0)),
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1.0,
              spreadRadius: 1,
              offset: Offset(-2, 0)),
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1.0,
              spreadRadius: 1,
              offset: Offset(0, -2))
        ]);
  }
}
