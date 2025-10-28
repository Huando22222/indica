//import 'package:bottom_navy_bar/bottom_navy_bar.dart';
// ignore_for_file: unused_import

import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

// class CustomNavigation_HomePage extends StatelessWidget {
//   final height;
//   const CustomNavigation_HomePage({Key? key, required this.height})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<BottomNav_Controller>(builder: (navMain) {
//       return BottomNavyBar(
//         containerHeight: height * 0.07,
//         selectedIndex: navMain.tabIndex.value,
//         onItemSelected: (index) {
//           navMain.changeTabIndex(index);
//           // if (index == 0)
//           //   Get.toNamed(CusRouteName.trangchu);
//           // else if (index == 1)
//           //   Get.toNamed(CusRouteName.bacsi);
//           // else if (index == 2)
//           //   Get.toNamed(CusRouteName.khambenh);
//           // else if (index == 3)
//           //   Get.toNamed(CusRouteName.cuahang);
//           // else if (index == 4) Get.toNamed(CusRouteName.caidat);
//         },
//         showElevation: true,
//         itemCornerRadius: 4.0,
//         items: [
//           BottomNavyBarItem(
//               icon: Icon(Icons.home),
//               title: Text(keyLang.a_38_Trang_chu.tr),
//               activeColor:
//                   navMain.tabIndex == 0 ? navMain.colorActive : Colors.blue),
//           BottomNavyBarItem(
//               icon: Icon(Icons.person),
//               title: Text(keyLang.a_39_Den_bac_Si.tr),
//               activeColor:
//                   navMain.tabIndex == 1 ? navMain.colorActive : Colors.blue),
//           BottomNavyBarItem(
//               icon: Icon(Icons.social_distance),
//               title: Text(keyLang.a_40_Kham_benh.tr),
//               activeColor:
//                   navMain.tabIndex == 2 ? navMain.colorActive : Colors.blue),
//           BottomNavyBarItem(
//               icon: Icon(Icons.storefront),
//               title: Text(keyLang.a_41_Cua_hang.tr),
//               activeColor:
//                   navMain.tabIndex == 3 ? navMain.colorActive : Colors.blue),
//           BottomNavyBarItem(
//               icon: Icon(Icons.settings),
//               title: Text(keyLang.a_42_Cai_dat.tr),
//               activeColor:
//                   navMain.tabIndex == 4 ? navMain.colorActive : Colors.blue),
//         ],
//       );
//     });
//   }
// }

class BottomCurvedNavigation_HomePage_DoiTac extends StatelessWidget {
  BottomCurvedNavigation_HomePage_DoiTac({Key? key, this.height})
      : super(key: key);
  final height;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNav_Controller>(builder: (navMain) {
      return CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        buttonBackgroundColor: Colors.transparent,
        color: Color.fromARGB(255, 224, 227, 231).withOpacity(0.6),
        animationDuration: Duration(milliseconds: 400),
        height: 50,
        items: <Widget>[
          _buildItem_doitac(0),
          Visibility(
              visible: true, //sign.roles.contains(Roles.Admin) ? false : true,
              child: _buildItem_doitac(1)),
          // Visibility(
          //     visible: sign.roles.contains(Roles.Admin) ? false : true,
          //     child: _buildItem_doitac(2)),
          // _buildItem(3),
          _buildItem_doitac(2),
          _buildItem_doitac(3),
        ],
        index: navMain.tabIndex.value,
        onTap: (index) {
          //Handle button tap
          navMain.changeTabIndex(index);
        },
      );
    });
  }

  _buildItem_doitac(int pos) {
    return Column(children: [
      Icon(
        pos == 0
            ? FontAwesomeIcons.houseChimneyMedical
            : (pos == 1
                ? FontAwesomeIcons.calendarPlus
                : (pos == 2
                    ? FontAwesomeIcons.circleDollarToSlot
                    : FontAwesomeIcons.circleInfo)),
        color: Colors.green,
        size: 26,
      ),
      Text(
        pos == 0
            ? keyLang.a_38_Trang_chu.tr
            : (pos == 1 ? 'Gửi bệnh' : (pos == 2 ? 'Chiết khấu' : 'Thông tin')),
        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
            fontSize: 10, color: Color.fromARGB(255, 44, 145, 48)),
      )
    ]);
  }
}

class BottomCurvedNavigation_HomePage extends StatelessWidget {
  BottomCurvedNavigation_HomePage({Key? key, this.height}) : super(key: key);
  final height;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNav_Controller>(builder: (navMain) {
      return CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        buttonBackgroundColor: Colors.transparent,
        color: Color.fromARGB(255, 224, 227, 231).withOpacity(0.6),
        animationDuration: Duration(milliseconds: 400),
        height: 50,
        items: <Widget>[
          _buildItem(0),
          Visibility(
              visible: true, // sign.roles.contains(Roles.Admin) ? false : true,
              child: _buildItem(1)),
          Visibility(
              visible: true, //sign.roles.contains(Roles.Admin) ? false : true,
              child: _buildItem(2)),
          // _buildItem(3),
          _buildItem(3),
        ],
        index: navMain.tabIndex.value,
        onTap: (index) {
          //Handle button tap
          navMain.changeTabIndex(index);
        },
      );
    });
  }

  _buildItem(int pos) {
    return Column(children: [
      Icon(
        pos == 0
            ? FontAwesomeIcons.houseChimneyMedical
            : (pos == 1
                ? FontAwesomeIcons.userDoctor
                : (pos == 2
                    ? FontAwesomeIcons.hospitalUser
                    : (
                        // pos == 3
                        //   ? FontAwesomeIcons.store
                        //   :
                        FontAwesomeIcons.circleInfo))),
        color: Colors.green,
        size: 26,
      ),
      Text(
        pos == 0
            ? keyLang.a_38_Trang_chu.tr
            : (pos == 1
                ? keyLang.a_89_Bac_si.tr
                : (pos == 2
                    ? keyLang.a_40_Kham_benh.tr
                    : (
                        // pos == 3 ? keyLang.a_41_Cua_hang.tr :
                        'Thông tin'))),
        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
            fontSize: 10, color: Color.fromARGB(255, 44, 145, 48)),
      )
    ]);
  }
}

class BottomCurvedNavigation_NoAccount_HomePage extends StatelessWidget {
  BottomCurvedNavigation_NoAccount_HomePage({Key? key, this.height})
      : super(key: key);
  final height;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNav_Controller>(builder: (navMain) {
      return CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        buttonBackgroundColor: Colors.transparent,
        color: Color.fromARGB(255, 224, 227, 231).withOpacity(0.6),
        animationDuration: Duration(milliseconds: 400),
        height: 50,
        items: <Widget>[
          _buildItem(0),
          Visibility(
              visible: true, //sign.roles.contains(Roles.Admin) ? false : true,
              child: _buildItem(1)),
          // _buildItem(2),
          _buildItem(2),
        ],
        index: navMain.tabIndex.value,
        onTap: (index) {
          //Handle button tap
          navMain.changeTabIndex(index);
        },
      );
    });
  }

  _buildItem(int pos) {
    return Column(children: [
      Icon(
        pos == 0
            ? FontAwesomeIcons.houseChimneyMedical
            : (pos == 1
                ? FontAwesomeIcons.userDoctor
                : (
                    // pos == 2
                    //   ? FontAwesomeIcons.store
                    //   :
                    FontAwesomeIcons.circleInfo)),
        color: Colors.green,
        size: 26,
      ),
      Text(
        pos == 0
            ? keyLang.a_38_Trang_chu.tr
            : (pos == 1
                ? keyLang.a_89_Bac_si.tr
                : (
                    // pos == 2
                    //   ? keyLang.a_41_Cua_hang.tr
                    //   :
                    keyLang.a_42_Cai_dat.tr)),
        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
            fontSize: 10, color: Color.fromARGB(255, 44, 145, 48)),
      )
    ]);
  }
}

class BottomCurvedNavigation_Admin_HomePage extends StatelessWidget {
  BottomCurvedNavigation_Admin_HomePage({Key? key, this.height})
      : super(key: key);
  final height;
  @override
  Widget build(BuildContext context) {
    // final SignIn_Controller sign = Get.find();
    return GetBuilder<BottomNav_Controller>(builder: (navMain) {
      return CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        buttonBackgroundColor: Colors.transparent,
        color: Color.fromARGB(255, 224, 227, 231).withOpacity(0.6),
        animationDuration: Duration(milliseconds: 400),
        height: 50,
        items: <Widget>[
          _buildItem(0),
          _buildItem(1),
          // Visibility(
          //     visible: sign.roles.contains(Roles.Admin) ? false : true,
          //     child: _buildItem(1)),
          // _buildItem(2),
          _buildItem(2),
        ],
        index: navMain.tabIndex.value,
        onTap: (index) {
          //Handle button tap
          navMain.changeTabIndex(index);
        },
      );
    });
  }

  _buildItem(int pos) {
    return Column(children: [
      Icon(
        pos == 0
            ? FontAwesomeIcons.houseChimneyMedical
            : (pos == 1
                ? FontAwesomeIcons.circleDollarToSlot
                : FontAwesomeIcons.circleInfo),
        color: Colors.green,
        size: 26,
      ),
      Text(
        pos == 0
            ? keyLang.a_38_Trang_chu.tr
            : (pos == 1 ? 'Doanh số' : keyLang.a_42_Cai_dat.tr),
        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
            fontSize: 10, color: Color.fromARGB(255, 44, 145, 48)),
      )
    ]);
  }
}

class BottomCurvedNavigation_Valid_HomePage extends StatelessWidget {
  BottomCurvedNavigation_Valid_HomePage({Key? key, this.height})
      : super(key: key);
  final height;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNav_Controller>(builder: (navMain) {
      return CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        buttonBackgroundColor: Colors.transparent,
        color: Color.fromARGB(255, 224, 227, 231).withOpacity(0.6),
        animationDuration: Duration(milliseconds: 400),
        height: 50,
        items: <Widget>[
          _buildItem(FontAwesomeIcons.houseChimneyMedical, 'Trang chủ'),
          _buildItem(FontAwesomeIcons.houseChimneyMedical, 'Trang chủ2'),
          _buildItem(FontAwesomeIcons.houseChimneyMedical, 'Trang chủ3'),
          _buildItem(FontAwesomeIcons.circleInfo, 'Thông tin'),
        ],
        index: navMain.tabIndex.value,
        onTap: (index) {
          //Handle button tap
          navMain.changeTabIndex(index);
        },
      );
    });
  }

  _buildItem(IconData icon, String title) {
    return Column(children: [
      Icon(
        icon,
        color: Colors.green,
        size: 26,
      ),
      Text(
        title,
        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
            fontSize: 10, color: Color.fromARGB(255, 44, 145, 48)),
      )
    ]);
  }
}
