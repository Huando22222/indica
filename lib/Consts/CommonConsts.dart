// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '/Consts/Fonts.dart';

class CommonConsts {
  static const String iOSId = 'vn.fomes.truongthang01'; //'vn.fomes.idc01';
  static const String androidId = 'com.fomes.clinic_truongthang';
  static const String tag_MainGlobal_Controller = 'tag_MainGbl';
  static const String tag_PanelFuntion_KhamBenh = 'tag_pnf_KhamBenh';
  static const String tag_PanelFuntion_TrangChu = 'tag_pnf_TrangChu';
  static const String NotConnectInternet = 'NotConnectInternet';
  static const String FOMES_TYPE = 'FOMES';
  static const String FOMES_STYPE = 'FOMES_S';
  // phòng khám demo
  // static const bool fomesApp = false;
  // static String DCOMID_main = 'A002';
  // static String ClinicName_main = 'Phòng khám đa khoa demo';
  // phòng khám q9
  // static const bool fomesApp = false;
  // static String DCOMID_main = 'A006';
  // static String ClinicName_main = 'Phòng khám đa khoa quốc tế MEC';

//phòng khám trường thắng
  static const bool fomesApp = false;
  static String DCOMID_main = 'A008';
  static String ClinicName_main = 'Trung tâm chẩn đoán y khoa INDICA';
//phòng khám Indica
  // static const bool fomesApp = false;
  // static String DCOMID_main = 'A009';
  // static String ClinicName_main = 'INDICA'; //'Phòng khám INDICA';

  // static const bool fomesApp = true;
  // static String DCOMID_main = '';
  // static String ClinicName_main = '';

  static String FOMESCurrentType = 'FOMES';
  static const Color colorText = Colors.blue;
  static const Color colorIcon = Colors.blue;
  static const Color prkColor = Color.fromARGB(255, 20, 105, 174);

  ///Style bold
  static const TextStyle textStyle_01 = TextStyle(
      color: CommonConsts.colorText, fontSize: 18, fontWeight: FontWeight.bold);

  static TextStyle textofGridMenu = TextStyle(
      color: Colors.red.shade300,
      fontSize: 18,
      fontWeight: FontWeight.bold,
      fontFamily: Fonts.SourceSerifPro);

  static const TextStyle TextStyle_titileListView = TextStyle(
      fontWeight: FontWeight.bold, fontFamily: Fonts.SourceSerifPro_Regular);

  static const TextStyle TextStyle_SubtitileListView = TextStyle(
      fontWeight: FontWeight.normal,
      fontSize: 15,
      fontFamily: Fonts.SourceSerifPro_Regular);
  static const TextStyle TextStyle_Font01 =
      TextStyle(fontWeight: FontWeight.bold, fontFamily: Fonts.SourceSerifPro);
  static const TextStyle TextStyle_Font01_Regular = TextStyle(
      fontWeight: FontWeight.bold, fontFamily: Fonts.SourceSerifPro_Regular);
  static const InputDecoration textDecor = InputDecoration(
    border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        borderSide: BorderSide(
            color: Colors.blueGrey, width: 1, style: BorderStyle.solid)),
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        borderSide: BorderSide(
            color: Color.fromRGBO(89, 193, 241, 1),
            width: 1,
            style: BorderStyle.solid)),
    hoverColor: Colors.amberAccent,
  );
  static double opacityShadow = 0.1;
  static double blurRadius = 2;
  static double spreadRadius = 2;
  static AppBar appBarTemplate(
      {required String title,
      List<Widget>? action,
      PreferredSizeWidget? bottom}) {
    return AppBar(
      title: Text(
        title,
        style:
            CommonConsts.TextStyle_Font01_Regular.copyWith(color: Colors.white),
      ),
      centerTitle: true,
      actions: action,
      flexibleSpace: Container(
        decoration: CommonConsts.decorAppbar,
      ),
      bottom: bottom,
    );
  }

  static InputDecoration decor_borderTextField = const InputDecoration(
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(width: 1, color: Colors.blue)),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        borderSide: BorderSide(width: 1, color: Colors.blue)),
  );
  static ButtonStyle buttonOutlineStyle = OutlinedButton.styleFrom(
      shape: const StadiumBorder(),
      side: BorderSide(width: 1.5, color: Colors.blue),
      backgroundColor: Colors.amber.shade300);

  static BoxDecoration decorHeaderMenu = BoxDecoration(
      border:
          Border.all(width: 1, color: const Color.fromARGB(255, 71, 164, 240)),
      color: Colors.white,
      borderRadius: const BorderRadius.all(Radius.elliptical(10, 15)),
      boxShadow: [
        BoxShadow(
            color: const Color.fromARGB(255, 84, 182, 248).withOpacity(0.6),
            offset: const Offset(0, 0.5))
      ]);
  static BoxDecoration decorAppbar = BoxDecoration(
      color: Colors.blue,
      shape: BoxShape.rectangle,
      // borderRadius: BorderRadius.only(
      //     topLeft: Radius.circular(80), topRight: Radius.circular(80)),
      gradient: LinearGradient(colors: [
        // Colors.lightBlueAccent.withOpacity(0.6),
        // Colors.blue,
        // Colors.lightBlue.withOpacity(0.6),
        Color.fromARGB(255, 39, 211, 148).withOpacity(0.6),
        Color.fromARGB(255, 10, 191, 43),
        Color.fromARGB(255, 37, 206, 144).withOpacity(0.6),
      ], begin: Alignment.bottomLeft, end: Alignment.bottomRight),
      borderRadius: const BorderRadius.all(Radius.circular(6)),
      boxShadow: [
        BoxShadow(
            color: Color.fromARGB(255, 243, 185, 84).withOpacity(opacityShadow),
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: const Offset(2, 0)),
        BoxShadow(
            color:
                Color.fromARGB(255, 230, 129, 118).withOpacity(opacityShadow),
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: const Offset(-2, 0)),
        BoxShadow(
            color:
                Color.fromARGB(255, 234, 109, 109).withOpacity(opacityShadow),
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: const Offset(0, -2)),
        BoxShadow(
            color: Colors.lightBlue.withOpacity(opacityShadow),
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: const Offset(0, 2))
        // BoxShadow(
        //     color: Colors.lightBlue.withOpacity(opacityShadow),
        //     blurRadius: blurRadius,
        //     spreadRadius: spreadRadius,
        //     offset: const Offset(2, 0)),
        // BoxShadow(
        //     color: Colors.lightBlue.withOpacity(opacityShadow),
        //     blurRadius: blurRadius,
        //     spreadRadius: spreadRadius,
        //     offset: const Offset(-2, 0)),
        // BoxShadow(
        //     color: Colors.lightBlue.withOpacity(opacityShadow),
        //     blurRadius: blurRadius,
        //     spreadRadius: spreadRadius,
        //     offset: const Offset(0, -2)),
        // BoxShadow(
        //     color: Colors.lightBlue.withOpacity(opacityShadow),
        //     blurRadius: blurRadius,
        //     spreadRadius: spreadRadius,
        //     offset: const Offset(0, 2))
      ]);
  static BoxDecoration decorBackgroundLogo_mec = BoxDecoration(
    color: Colors.blue,
    shape: BoxShape.rectangle,
    gradient: LinearGradient(colors: [
      Color.fromARGB(255, 243, 197, 194),
      Color.fromARGB(255, 234, 228, 228),
      Color.fromARGB(255, 230, 161, 156)
    ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
    borderRadius: const BorderRadius.all(Radius.circular(6)),
    // boxShadow: [
    //   BoxShadow(
    //       color: Color.fromARGB(255, 244, 100, 71).withOpacity(opacityShadow),
    //       blurRadius: blurRadius,
    //       spreadRadius: spreadRadius,
    //       offset: const Offset(2, 0)),
    //   BoxShadow(
    //       color: Color.fromARGB(255, 209, 73, 55).withOpacity(opacityShadow),
    //       blurRadius: blurRadius,
    //       spreadRadius: spreadRadius,
    //       offset: const Offset(-2, 0)),
    //   BoxShadow(
    //       color: Color.fromARGB(255, 214, 71, 24).withOpacity(opacityShadow),
    //       blurRadius: blurRadius,
    //       spreadRadius: spreadRadius,
    //       offset: const Offset(0, -2)),
    //   BoxShadow(
    //       color: Color.fromARGB(255, 227, 77, 54).withOpacity(opacityShadow),
    //       blurRadius: blurRadius,
    //       spreadRadius: spreadRadius,
    //       offset: const Offset(0, 2))
    // ]
  );
  static BoxDecoration decirBorderTextField = BoxDecoration(
    border:
        Border.all(width: 1, color: const Color.fromARGB(255, 42, 145, 230)),
    color: Colors.white,
    borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(5),
        topRight: Radius.circular(5),
        bottomLeft: Radius.circular(5),
        bottomRight: Radius.circular(5)),
  );
  static BoxDecoration decorBoxBorder = BoxDecoration(
    border: Border.all(width: 1, color: Colors.green.shade500),
    color: Colors.white,
    borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(5),
        topRight: Radius.circular(5),
        bottomLeft: Radius.circular(5),
        bottomRight: Radius.circular(5)),
  );
  static BoxDecoration decorIconTabMenu = BoxDecoration(
      color: Colors.green,
      shape: BoxShape.rectangle,
      // borderRadius: BorderRadius.only(
      //     topLeft: Radius.circular(80), topRight: Radius.circular(80)),
      gradient: LinearGradient(colors: [
        Colors.greenAccent.withOpacity(0.6),
        Colors.green,
        Colors.greenAccent.withOpacity(0.6),
      ], begin: Alignment.bottomLeft, end: Alignment.bottomRight),
      borderRadius: const BorderRadius.all(Radius.circular(6)),
      boxShadow: [
        BoxShadow(
            color: Colors.greenAccent.withOpacity(opacityShadow),
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: const Offset(2, 0)),
        BoxShadow(
            color: Colors.greenAccent.withOpacity(opacityShadow),
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: const Offset(-2, 0)),
        BoxShadow(
            color: Colors.greenAccent.withOpacity(opacityShadow),
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: const Offset(0, -2)),
        BoxShadow(
            color: Colors.greenAccent.withOpacity(opacityShadow),
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
            offset: const Offset(0, 2))
      ]);

  static BoxDecoration decorIconMain() {
//  double opacityShadow = 0.1;
//  double blurRadius =0.5;
//  double spreadRadius = 0.3;
    return BoxDecoration(
        //color: Colors.white,
        shape: BoxShape.rectangle,
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        gradient: LinearGradient(colors: [
          // Colors.cyanAccent.withOpacity(0.2),
          Colors.white.withOpacity(0.07),
          const Color.fromARGB(255, 75, 238, 238).withOpacity(0.2),
        ], stops: const [
          0.3,
          1
        ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        border: Border.all(width: 1, color: Colors.white),
        boxShadow: const [
          // BoxShadow(
          //     color: Colors.blue.withOpacity(opacityShadow),
          //     blurRadius: blurRadius,
          //     spreadRadius: spreadRadius,
          //     offset: Offset(2, 0))
          //     ,
          // BoxShadow(
          //     color: Colors.blue.withOpacity(opacityShadow),
          //     blurRadius: blurRadius,
          //     spreadRadius: spreadRadius,
          //     offset: Offset(-2, 0)),
          // BoxShadow(
          //     color: Colors.blue.withOpacity(opacityShadow),
          //     blurRadius: blurRadius,
          //     spreadRadius: spreadRadius,
          //     offset: Offset(0, -2)),
          // BoxShadow(
          //     color: Colors.blue.withOpacity(opacityShadow),
          //     blurRadius: blurRadius,
          //     spreadRadius: spreadRadius,
          //     offset: Offset(0, 2))
        ]);
  }

  static BoxDecoration decorItemListAllBorder({Color? backcolor}) {
    return BoxDecoration(
        border: Border.all(width: 1, color: Colors.green),
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(15)));
  }

  static BoxDecoration decorItemList({Color? backcolor}) {
    return const BoxDecoration(
        gradient: LinearGradient(
            stops: [0.01, 0.01], colors: [Colors.green, Colors.white]),
        borderRadius: BorderRadius.all(Radius.circular(6)));
  }

  static BoxDecoration decorPanelFunctionTop({Color? backcolor}) {
    const _opacityShadow = 1.0;
    const _blurRadius = 0.1;
    const _spreadRadius = 0.1;
    return BoxDecoration(
        color: backcolor ?? Colors.white,
        shape: BoxShape.rectangle,
        borderRadius: const BorderRadius.all(Radius.circular(5)),
        // gradient: LinearGradient(colors: [
        //   // Colors.cyanAccent.withOpacity(0.2),
        //   Color.fromARGB(255, 233, 225, 225).withOpacity(0.3),
        //   Color.fromARGB(255, 255, 255, 255).withOpacity(0.07),
        //   Color.fromARGB(255, 94, 152, 238).withOpacity(0.15),
        // ], stops: [
        //   0.3,
        //   0.5,
        //   1
        // ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        border: Border.all(width: 1, color: Colors.white),
        boxShadow: [
          BoxShadow(
              color: const Color.fromARGB(255, 58, 93, 110)
                  .withOpacity(_opacityShadow),
              blurRadius: _blurRadius,
              spreadRadius: _spreadRadius,
              offset: const Offset(0, 0.3)),
          BoxShadow(
              color: const Color.fromARGB(255, 215, 211, 211)
                  .withOpacity(_opacityShadow),
              blurRadius: _blurRadius,
              spreadRadius: _spreadRadius,
              offset: const Offset(-2, 0)),
          const BoxShadow(
              color: Color.fromARGB(255, 215, 211, 211),
              blurRadius: _blurRadius,
              spreadRadius: _spreadRadius,
              offset: Offset(0, -2)),
          const BoxShadow(
              color: Color.fromARGB(255, 215, 211, 211),
              blurRadius: _blurRadius,
              spreadRadius: _spreadRadius,
              offset: Offset(0.3, 0))
        ]);
  }

  static BoxDecoration decorPanelGroupKhamBenh({Color? backcolor}) {
    const _opacityShadow = 1.0;
    const _blurRadius = 0.1;
    const _spreadRadius = 0.1;
    return BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle,
        borderRadius: const BorderRadius.all(Radius.circular(5)),
        // gradient: LinearGradient(colors: [
        //   // Colors.cyanAccent.withOpacity(0.2),
        //   Color.fromARGB(255, 233, 225, 225).withOpacity(0.3),
        //   Color.fromARGB(255, 255, 255, 255).withOpacity(0.07),
        //   Color.fromARGB(255, 94, 152, 238).withOpacity(0.15),
        // ], stops: [
        //   0.3,
        //   0.5,
        //   1
        // ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        border: Border.all(width: 1, color: Colors.white),
        boxShadow: [
          BoxShadow(
              color: const Color.fromARGB(255, 58, 93, 110)
                  .withOpacity(_opacityShadow),
              blurRadius: _blurRadius,
              spreadRadius: _spreadRadius,
              offset: const Offset(0, 0.3)),
          BoxShadow(
              color: const Color.fromARGB(255, 215, 211, 211)
                  .withOpacity(_opacityShadow),
              blurRadius: _blurRadius,
              spreadRadius: _spreadRadius,
              offset: const Offset(-2, 0)),
          const BoxShadow(
              color: Color.fromARGB(255, 215, 211, 211),
              blurRadius: _blurRadius,
              spreadRadius: _spreadRadius,
              offset: Offset(0, -2)),
          const BoxShadow(
              color: Color.fromARGB(255, 215, 211, 211),
              blurRadius: _blurRadius,
              spreadRadius: _spreadRadius,
              offset: Offset(0.3, 0))
        ]);
  }

  static BoxDecoration decorBackgroundItemProduct() {
    const opacityShadow = 0.1;
    const blurRadius = 0.5;
    const spreadRadius = 0.1;
    return BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        //color: Color.fromARGB(255, 104, 19, 209),
        gradient: LinearGradient(colors: [
          Colors.white.withOpacity(0.8),
          Colors.white.withOpacity(0.7),
          Colors.white.withOpacity(0.9),
        ], stops: const [
          0.3,
          0.5,
          1
        ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        boxShadow: [
          BoxShadow(
              color: const Color.fromARGB(255, 186, 191, 197)
                  .withOpacity(opacityShadow),
              blurRadius: blurRadius,
              spreadRadius: spreadRadius,
              offset: const Offset(2, 0)),
          BoxShadow(
              color: const Color.fromARGB(255, 187, 195, 204)
                  .withOpacity(opacityShadow),
              blurRadius: blurRadius,
              spreadRadius: spreadRadius,
              offset: const Offset(-2, 0)),
          BoxShadow(
              color: const Color.fromARGB(255, 208, 221, 234)
                  .withOpacity(opacityShadow),
              blurRadius: blurRadius,
              spreadRadius: spreadRadius,
              offset: const Offset(0, -2)),
          BoxShadow(
              color: const Color.fromARGB(255, 190, 193, 196)
                  .withOpacity(opacityShadow),
              blurRadius: blurRadius,
              spreadRadius: spreadRadius,
              offset: const Offset(0, 2))
        ]);
  }

  static void showWaitData(String titile) {
    EasyLoading.show(
      status: titile,
      // indicator: Icon(Icons.waving_hand),
      maskType: EasyLoadingMaskType.clear,
    );
    // return CircularProgressIndicator(
    //   valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    // );
  }

  static void showdismiss() {
    EasyLoading.dismiss();
  }

  static void showInfo({required String status, Duration? duration}) {
    EasyLoading.showInfo(status,
        duration: duration, maskType: EasyLoadingMaskType.clear);
  }
}

class Roles {
  static const String Guest = 'Guest';
  static const String Doctor = 'Doctor';
  static const String Store = 'Store';
  static const String Admin = 'Administrator';
  static const String Partner = 'Partner';
}

class TypeIconWarning {
  static const Icon info = Icon(
    FontAwesomeIcons.circleInfo,
    color: Colors.blue,
  );
  static const Icon warning = Icon(
    FontAwesomeIcons.circleExclamation,
    color: Color.fromARGB(255, 231, 154, 30),
  );
  static const Icon Error = Icon(
    FontAwesomeIcons.triangleExclamation,
    color: Colors.red,
  );
}

enum PnftKhamBenh {
  Kham_truc_tuyen,
  Chi_So_Co_The,
  Chi_so_xet_nghiem,
  Phat_do_dieu_tri,
  Kham,
  Dat_lich
}

enum PnftTrangChu { Phong_Kham, Lich_Lam_Viec, Dich_Vu, Goi_dich_vu }
