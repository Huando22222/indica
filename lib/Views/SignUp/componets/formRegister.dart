import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

import 'already_account.dart';

class frm_Register extends StatelessWidget {
  const frm_Register({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Form(
        child: Container(
          height: size.height,
          width: size.width,
          color: Colors.transparent,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                _buildAvartar(),
                SizedBox(
                  height: 10,
                ),
                _buildTenGiaoDich(size.width),
                _buildHoTen(size.width),
                _buildNgaySinh(size.width),
                _buildGioiTinh(size.width),
                _buildHonNhan(size.width),
                _buildSoNha(size.width),
                _buildXaPhuong(size.width),
                _buildQuanHuyen(size.width),
                _buildTinhThanh(size.width),
                _buildQuocGia(size.width),
                _buildDienThoai(size.width),
                _buildEmail(size.width),
                _buildCanCuocCongDan(size.width),
                _buildNgheNghiep(size.width),
                _buildDangKy(size.width),
                SizedBox(
                  height: 10,
                ),
                already_account()
              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildAvartar() {
    return Center(
      child: CircleAvatar(
        radius: 80,
        backgroundColor: Colors.blue,
        child: Image.asset(
          AppImage.no_avatar,
          height: 100,
          width: 100,
        ),
      ),
    );
  }

  _buildTenGiaoDich(double width) {
    return Visibility(
      child: textLable_typ01(
        lable_: keyLang.a_10_TEN_GIAO_DICH.tr,
        widthFactor_: 0.98,
        witdth: width,
      ),
      visible: true,
    );
  }

  _buildHoTen(double width) {
    return textLable_typ01(
      lable_: keyLang.a_11_HO_TEN.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildNgaySinh(double width) {
    return textLable_typ01(
      lable_: keyLang.a_12_NGAYSINH.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildGioiTinh(double width) {
    return textLable_typ01(
      lable_: keyLang.a_13_GIOI_TINH.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildHonNhan(double width) {
    return textLable_typ01(
      lable_: keyLang.a_14_HON_NHAN.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildSoNha(double width) {
    return textLable_typ01(
      lable_: keyLang.a_15_SO_NHA.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildXaPhuong(double width) {
    return textLable_typ01(
      lable_: keyLang.a_16_XA_PHUONG.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildQuanHuyen(double width) {
    return textLable_typ01(
      lable_: keyLang.a_17_QUAN_HUYEN.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildTinhThanh(double width) {
    return textLable_typ01(
      lable_: keyLang.a_18_TINH_THANH.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildQuocGia(double width) {
    return textLable_typ01(
      lable_: keyLang.a_19_QUOC_GIA.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildDienThoai(double width) {
    return textLable_typ01(
      lable_: keyLang.a_20_DIEN_THOAI.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildEmail(double width) {
    return textLable_typ01(
      lable_: keyLang.a_21_EMAIL.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildCanCuocCongDan(double width) {
    return textLable_typ01(
      lable_: keyLang.a_24_CAN_CUOC_CONG_DAN.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildNgheNghiep(double width) {
    return textLable_typ01(
      lable_: keyLang.a_25_NGHE_NGHIEP.tr,
      widthFactor_: 0.98,
      witdth: width,
    );
  }

  _buildDangKy(double width) {
    return Button_typ01(
      buttonText_: keyLang.a_6_DANG_KY.tr,
      widthFactor_: 0.3,
    );
  }
}
