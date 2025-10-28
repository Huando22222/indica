import 'package:flutter/material.dart';
import 'package:get/get.dart';

class datLichHenBacSiController extends GetxController {
  final GlobalKey<FormState> frmkey = GlobalKey<FormState>();
  TextEditingController txtYeuCau = TextEditingController();
  TextEditingController txtTrieuChung = TextEditingController();
  TextEditingController txtDienThoai = TextEditingController();
  TextEditingController txtNgayHen = TextEditingController();
  TextEditingController txtGioHen = TextEditingController();
  FocusNode nodeYeuCau = FocusNode();
  FocusNode nodeTrieuChung = FocusNode();
  FocusNode nodeNgay = FocusNode();
  FocusNode nodeGio = FocusNode();
  FocusNode nodeDienThoai = FocusNode();
}
