import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/MiddleWare_FomesApp.dart';
import 'package:fomes_mobile/Views/ChooseServer/chooseServerUrl.dart';
import 'package:fomes_mobile/Views/HomePage/HomePage_View_NotActive.dart';
import 'package:fomes_mobile/chooseUrlView.dart';
import 'package:get/get.dart';
import '/Views/HomePage/HomePageAdmin_View.dart';
import '/Views/HomePage/HomePage_View.dart';
import '/Views/HomePage/HomePage_View_NotSignIn.dart';
import '/Views/HomePage/components/BacSi/LichLamViecBacSi/lichLamViecBacSi_View.dart';
import '/Views/HomePage/components/BacSi/bacSiMain_View.dart';
import '/Views/HomePage/components/CaiDat/caiDatMain_View.dart';
// import '/Views/HomePage/components/CuaHang/cuaHangMain_View.dart';
import '/Views/HomePage/components/KhamBenh/SucKhoe/chiTiet_chisocothe_View.dart';
import '/Views/HomePage/components/KhamBenh/khamBenhMain_view.dart';
import '/Views/HomePage/components/TrangChu/DatLichHen/lichHenBacSi.dart';
import '/Views/HomePage/components/TrangChu/PhongKham/danhSachPhongKham_BacSi_View.dart';
import '/Views/HomePage/components/TrangChu/PhongKham/goiDichVu_View.dart';
import '/Views/HomePage/components/TrangChu/PhongKham/nhomdichVu_View.dart';
import '/Views/HomePage/components/TrangChu/PhongKham/phongKham_View.dart';
import '/Views/HomePage/components/TrangChu/PhongKham/soanThuNgoView.dart';
import '/Views/SignUp/signUp_View.dart';
import '/Views/login/login_View.dart';

class CusRouteName_FomesApp {
  static const mainPage = '/HomePage';
  static const HomePage_View_NotSignIn = '/HomePage_View_NotSignIn';
  static const HomePage_View_NotActive = '/HomePage_View_NotActive';
  static const chooseServerUrl = '/chooseServer';
  static const HomePage_Admin = '/HomePage_Admin';
  static const trangchu = '/trangChu';
  static const khambenh = '/khambenh';
  static const soanThuNgo = '/soanthungo';
  static const phongKham = '/phongKham';
  static const chisocothe_detail = '/chisocothe_detail';
  static const bacsi = '/bacsi';
  static const cuahang = '/cuahang';
  static const caidat = '/caidat';
  static const dangKyTaiKhoan = '/dangkytaikhoan';
  static const danhSachPhongKham = '/danhSachPhongKham';
  static const dangNhap = '/dangNhap';
  static const lichLamViecBacSi = '/lichlamviecBacSi';
  static const datHenBacSi = '/datlichhenBacSi';
  static const nhomDichVu = '/nhomDichVu';
  static const goiDichVu = '/goiDichVu';
  static const login = '/login';
  static const chooseUrlView = '/chooseUrlView';
}

//route for GetX
Transition trans = Transition.noTransition;
final getPages_FomesApp = [
  GetPage(
      name: CusRouteName_FomesApp.chooseUrlView,
      page: chooseUrlView.new,
      transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.chooseServerUrl,
      page: chooseServerUrl.new,
      transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.mainPage,
      page: HomePage.new,
      middlewares: [Checklogin_FomesApp(), CheckSelectPhongKham_FomesApp()],
      transition: trans,
      transitionDuration: const Duration(seconds: 1)),
  GetPage(
      name: CusRouteName_FomesApp.HomePage_View_NotSignIn,
      page: HomePage_View_NotSignIn.new,
      transition: trans,
      transitionDuration: const Duration(seconds: 1)),
  GetPage(
      name: CusRouteName_FomesApp.HomePage_View_NotActive,
      page: HomePage_View_NotActive.new,
      // middlewares: [checklogin(), checkSelectPhongKham()],
      transition: trans,
      transitionDuration: const Duration(seconds: 1)),
  GetPage(
      name: CusRouteName_FomesApp.HomePage_Admin,
      page: HomePageAdmin_View.new,
      // middlewares: [checklogin(), checkSelectPhongKham()],
      transition: trans,
      transitionDuration: const Duration(seconds: 1)),
  GetPage(
      name: CusRouteName_FomesApp.dangKyTaiKhoan,
      page: SingUp_View.new,
      transition: trans,
      transitionDuration: const Duration(seconds: 1)),
  GetPage(
      name: CusRouteName_FomesApp.dangNhap,
      page: LogIn_View.new,
      transition: trans,
      transitionDuration: const Duration(seconds: 1)),
  GetPage(
      name: CusRouteName_FomesApp.danhSachPhongKham,
      page: danhSachPhongKham_BacSi_View.new,
      transition: trans,
      transitionDuration: const Duration(seconds: 1)),
  GetPage(
      name: CusRouteName_FomesApp.khambenh,
      page: khamBenhMain_view.new,
      transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.phongKham,
      page: phongKham_View.new,
      transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.soanThuNgo,
      page: soanThuNgo_View.new,
      transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.chisocothe_detail,
      page: chiTiet_ChiSoCoThe_View.new,
      transition: trans,
      transitionDuration: const Duration(seconds: 1)),
  GetPage(
      name: CusRouteName_FomesApp.lichLamViecBacSi,
      page: lichLamViecBacSi_View.new,
      transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.datHenBacSi,
      page: lichHenBacSi.new,
      transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.goiDichVu,
      page: goiDichVu_View.new,
      transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.nhomDichVu,
      page: nhomDichVu_View.new,
      transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.bacsi,
      page: bacSiMain_View.new,
      transition: trans),
  // GetPage(
  //     name: CusRouteName_FomesApp.cuahang,
  //     page: cuaHangMain_View.new,
  //     transition: trans),
  GetPage(
      name: CusRouteName_FomesApp.caidat,
      page: caiDatMain_View.new,
      transition: trans),
];
//end route

Route<dynamic> cusRouting(RouteSettings settings) {
  //final agrs = settings.arguments;
  switch (settings.name) {
    case CusRouteName_FomesApp.trangchu:
      return MaterialPageRoute(builder: (_) => HomePage());
    case CusRouteName_FomesApp.khambenh:
      {
        return MaterialPageRoute(builder: (_) => const khamBenhMain_view());
      }
    case CusRouteName_FomesApp.chisocothe_detail:
      {
        return MaterialPageRoute(
            builder: (_) => const chiTiet_ChiSoCoThe_View());
        // if (agrs is PhoneData) {
        //   return MaterialPageRoute(
        //       builder: (_) => Scr_PhoneDetail(phonedata: agrs));
        // } else
        //   return _errorRouting();
      }
    default:
      return _errorRouting();
  }
}

Route<dynamic> _errorRouting() {
  return MaterialPageRoute(builder: (_) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Error"),
      ),
      body: const Center(
        child: Text("Invalid Route"),
      ),
    );
  });
}
