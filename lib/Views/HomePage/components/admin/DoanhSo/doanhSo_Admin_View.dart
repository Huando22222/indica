import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class doanhSo_Admin_View extends StatelessWidget {
  doanhSo_Admin_View({Key? key}) : super(key: key);
  SignIn_Controller sign = Get.find();
  final listTongHop = [].obs;
  final listKhoaPhong = [].obs;
  final listNhomDV = [].obs;
  final listDuocPham = [].obs;
  final filter_thoigian = ['Hôm qua', 'Hôm nay', 'Tuần này', 'Tháng này'];
  final txt_fDate_TongHop = TextEditingController();
  final txt_tDate_TongHop = TextEditingController();
  final txt_fDate_Khoa = TextEditingController();
  final txt_tDate_Khoa = TextEditingController();
  final txt_fDate_Nhom = TextEditingController();
  final txt_tDate_Nhom = TextEditingController();
  final txt_fDate_Duocpham = TextEditingController();
  final txt_tDate_Duocpham = TextEditingController();
  final indexFilterTongHop =
      0.obs; //0 hôm qua, 1 hôm nay, 2 tuần này, 4 tháng này
  final indexFilterKhoaPhong = 0.obs;
  final indexFilterNhom = 0.obs;
  final indexFilterDuocPham = 0.obs;
  final indexTabMain = 0.obs; //0 tổng hợp, 1 khoa phòng, 2 nhóm , 3 dược
  final khamBenhController pkctrl = Get.find();
  getTongHop() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    String fdate = '';
    String tDate = '';
    if (indexTabMain.value == 0) {
      fdate = CommonFunts.convertDateString(txt_fDate_TongHop.text);
      tDate = CommonFunts.convertDateString(txt_tDate_TongHop.text);
      var res = await pkctrl.Get_DoanhSoTongHop(fDate: fdate, tDate: tDate);
      if (res.Succeeded) {
        listTongHop.value = CommonFunts.TolowerAllkeys(res.Data);
      }
    } else if (indexTabMain.value == 1) {
      fdate = CommonFunts.convertDateString(txt_fDate_Khoa.text);
      tDate = CommonFunts.convertDateString(txt_tDate_Khoa.text);
      var res =
          await pkctrl.Get_DoanhSoKhoaThucHien(fDate: fdate, tDate: tDate);
      if (res.Succeeded) {
        listKhoaPhong.value = CommonFunts.TolowerAllkeys(res.Data);
      }
    } else if (indexTabMain.value == 2) {
      fdate = CommonFunts.convertDateString(txt_fDate_Nhom.text);
      tDate = CommonFunts.convertDateString(txt_tDate_Nhom.text);
      var res = await pkctrl.Get_DoanhSoNhomDichVu(fDate: fdate, tDate: tDate);
      if (res.Succeeded) {
        listNhomDV.value = CommonFunts.TolowerAllkeys(res.Data);
      }
    } else if (indexTabMain.value == 3) {
      fdate = CommonFunts.convertDateString(txt_fDate_Duocpham.text);
      tDate = CommonFunts.convertDateString(txt_tDate_Duocpham.text);
      var res = await pkctrl.Get_DoanhSoNhomThuoc(fDate: fdate, tDate: tDate);
      if (res.Succeeded) {
        listDuocPham.value = CommonFunts.TolowerAllkeys(res.Data);
      }
    }

    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    txt_fDate_TongHop.text = txt_tDate_TongHop.text = txt_fDate_Khoa.text =
        txt_tDate_Khoa.text = txt_fDate_Nhom.text = txt_tDate_Nhom
            .text = txt_fDate_Duocpham.text = txt_tDate_Duocpham
                .text =
            CommonFunts.toDateTime(DateTime.now(), formatDate: 'dd/MM/yyyy');
    getTongHop();
    return SafeArea(
      child: DefaultTabController(
        length: 4,
        initialIndex: 0,
        child: Scaffold(
          appBar: CommonConsts.appBarTemplate(
              title: 'Doanh số phòng khám',
              bottom: TabBar(
                  onTap: (value) {
                    indexTabMain.value = value;
                    if (indexTabMain.value == 1) {
                      if (listKhoaPhong.length == 0) getTongHop();
                    } else if (indexTabMain.value == 2) {
                      if (listNhomDV.length == 0) getTongHop();
                    } else if (indexTabMain.value == 3) {
                      if (listDuocPham.length == 0) getTongHop();
                    }
                  },
                  indicatorWeight: 5,
                  indicator: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.all(Radius.circular(3))),
                  tabs: [
                    Tab(
                      child: Text(
                        'Tổng hợp',
                        style: CommonConsts.TextStyle_Font01.copyWith(
                            color: Colors.white, fontSize: 15),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'Khoa phòng',
                        style: CommonConsts.TextStyle_Font01.copyWith(
                            color: Colors.white, fontSize: 15),
                      ),
                    ),
                    Tab(
                      child: Center(
                        child: Text(
                          'Nhóm dịch vụ',
                          style: CommonConsts.TextStyle_Font01.copyWith(
                              color: Colors.white, fontSize: 15),
                        ),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'Dược phẩm',
                        style: CommonConsts.TextStyle_Font01.copyWith(
                            color: Colors.white, fontSize: 15),
                      ),
                    ),
                  ])),
          body: TabBarView(
            children: [
              _buildTongHop(context, indexFilterTongHop, listTongHop,
                  txt_fDate_TongHop, txt_tDate_TongHop),
              _buildTongHop(context, indexFilterKhoaPhong, listKhoaPhong,
                  txt_fDate_Khoa, txt_tDate_Khoa),
              _buildTongHop(context, indexFilterNhom, listNhomDV,
                  txt_fDate_Nhom, txt_tDate_Nhom),
              _buildTongHop(context, indexFilterDuocPham, listDuocPham,
                  txt_fDate_Duocpham, txt_tDate_Duocpham),
            ],
          ),
        ),
      ),
    );
  }

  Widget itemDoanhSo(dynamic it) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: CommonConsts.decorIconMain(),
        child: Row(
          children: [
            textTemplate(
                title: it['title'],
                color: ((it['title'] == 'Tổng tiền') ||
                        (it['title'] == 'Thành tiền') ||
                        (it['title'] == 'Thực thu'))
                    ? Colors.brown
                    : ((it['title'] == 'Tiền chi')
                        ? Color.fromARGB(255, 235, 194, 72)
                        : null),
                fontsize: 18),
            Spacer(),
            textTemplate(
                title: NumberFormat.decimalPattern().format(it['value']),
                fontsize: 18,
                color: ((it['title'] == 'Tổng tiền') ||
                        (it['title'] == 'Thành tiền') ||
                        (it['title'] == 'Thực thu'))
                    ? Colors.brown
                    : ((it['title'] == 'Tiền chi')
                        ? Color.fromARGB(255, 235, 194, 72)
                        : Colors.green)),
          ],
        ),
      ),
    );
  }

  Widget buildButtonHeader(
      {required String title, required void Function()? onPressed}) {
    return Container(
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(side: BorderSide.none),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.calendar_month_outlined,
              color: Color.fromARGB(255, 94, 144, 186),
            ),
            SizedBox(
              height: 5,
            ),
            Text(
              title,
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: CommonConsts.prkColor),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTongHop(BuildContext context, RxInt indexFilter, RxList listData,
      TextEditingController txtFdate, TextEditingController txtTdate) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: Column(
        children: [
          buildFilterWidget(context, indexFilter, txtFdate, txtTdate),
          Expanded(
            child: Obx(() => ListView.builder(
                itemCount: listData.length,
                itemBuilder: (context, index) {
                  return itemDoanhSo(listData[index]);
                })),
          ),
        ],
      ),
    );
  }

  Container buildFilterWidget(BuildContext context, RxInt indexFilter,
      TextEditingController txtFdate, TextEditingController txtTdate) {
    return Container(
      height: 100,
      width: Get.width,
      child: Column(
        children: [
          //Obx(() => _filterTongHop(indexFilter)),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  children: [
                    textTemplate(title: 'Từ ngày:'),
                    _buildTextNgayKham(context, txtFdate),
                    textTemplate(title: 'tới ngày:'),
                    _buildTextNgayKham(context, txtTdate),
                  ],
                ),
                IconButton(
                    onPressed: () {
                      getTongHop();
                    },
                    icon: Icon(
                      FontAwesomeIcons.searchengin,
                      color: CommonConsts.prkColor,
                    ))
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 5.0),
                  child: OutlinedButton(
                      style: CommonConsts.buttonOutlineStyle.copyWith(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green)),
                      onPressed: () {
                        DateTime dt = DateTime.now().add(Duration(days: -1));
                        if (indexTabMain.value == 0) {
                          txt_fDate_TongHop.text = CommonFunts.toDateTime(dt);
                          txt_tDate_TongHop.text = CommonFunts.toDateTime(dt);
                        } else if (indexTabMain.value == 1) {
                          txt_fDate_Khoa.text = CommonFunts.toDateTime(dt);
                          txt_tDate_Khoa.text = CommonFunts.toDateTime(dt);
                        } else if (indexTabMain.value == 2) {
                          txt_fDate_Nhom.text = CommonFunts.toDateTime(dt);
                          txt_tDate_Nhom.text = CommonFunts.toDateTime(dt);
                        } else if (indexTabMain.value == 3) {
                          txt_fDate_Duocpham.text = CommonFunts.toDateTime(dt);
                          txt_tDate_Duocpham.text = CommonFunts.toDateTime(dt);
                        }
                        getTongHop();
                      },
                      child: textTemplate(
                          title: filter_thoigian[0], color: Colors.white)),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 5.0),
                  child: OutlinedButton(
                      style: CommonConsts.buttonOutlineStyle.copyWith(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green)),
                      onPressed: () {
                        DateTime dt = DateTime.now();

                        if (indexTabMain.value == 0) {
                          txt_fDate_TongHop.text = CommonFunts.toDateTime(dt);
                          txt_tDate_TongHop.text = CommonFunts.toDateTime(dt);
                        } else if (indexTabMain.value == 1) {
                          txt_fDate_Khoa.text = CommonFunts.toDateTime(dt);
                          txt_tDate_Khoa.text = CommonFunts.toDateTime(dt);
                        } else if (indexTabMain.value == 2) {
                          txt_fDate_Nhom.text = CommonFunts.toDateTime(dt);
                          txt_tDate_Nhom.text = CommonFunts.toDateTime(dt);
                        } else if (indexTabMain.value == 3) {
                          txt_fDate_Duocpham.text = CommonFunts.toDateTime(dt);
                          txt_tDate_Duocpham.text = CommonFunts.toDateTime(dt);
                        }
                        getTongHop();
                      },
                      child: textTemplate(
                          title: filter_thoigian[1], color: Colors.white)),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 5.0),
                  child: OutlinedButton(
                      style: CommonConsts.buttonOutlineStyle.copyWith(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green)),
                      onPressed: () {
                        DateTime dtNow = DateTime.now();
                        int currentDay = dtNow.weekday;
                        DateTime firstDayOfWeek =
                            dtNow.subtract(Duration(days: currentDay));
                        if (indexTabMain.value == 0) {
                          txt_fDate_TongHop.text =
                              CommonFunts.toDateTime(firstDayOfWeek);
                          txt_tDate_TongHop.text =
                              CommonFunts.toDateTime(dtNow);
                        } else if (indexTabMain.value == 1) {
                          txt_fDate_Khoa.text =
                              CommonFunts.toDateTime(firstDayOfWeek);
                          txt_tDate_Khoa.text = CommonFunts.toDateTime(dtNow);
                        } else if (indexTabMain.value == 2) {
                          txt_fDate_Nhom.text =
                              CommonFunts.toDateTime(firstDayOfWeek);
                          txt_tDate_Nhom.text = CommonFunts.toDateTime(dtNow);
                        } else if (indexTabMain.value == 3) {
                          txt_fDate_Duocpham.text =
                              CommonFunts.toDateTime(firstDayOfWeek);
                          txt_tDate_Duocpham.text =
                              CommonFunts.toDateTime(dtNow);
                        }
                        getTongHop();
                      },
                      child: textTemplate(
                          title: filter_thoigian[2], color: Colors.white)),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 5.0),
                  child: OutlinedButton(
                      style: CommonConsts.buttonOutlineStyle.copyWith(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.green)),
                      onPressed: () {
                        DateTime dtNow = DateTime.now();
                        DateTime firstDayOfMonth =
                            DateTime(dtNow.year, dtNow.month, 1);
                        if (indexTabMain.value == 0) {
                          txt_fDate_TongHop.text =
                              CommonFunts.toDateTime(firstDayOfMonth);
                          txt_tDate_TongHop.text =
                              CommonFunts.toDateTime(dtNow);
                        } else if (indexTabMain.value == 1) {
                          txt_fDate_Khoa.text =
                              CommonFunts.toDateTime(firstDayOfMonth);
                          txt_tDate_Khoa.text = CommonFunts.toDateTime(dtNow);
                        } else if (indexTabMain.value == 2) {
                          txt_fDate_Nhom.text =
                              CommonFunts.toDateTime(firstDayOfMonth);
                          txt_tDate_Nhom.text = CommonFunts.toDateTime(dtNow);
                        } else if (indexTabMain.value == 3) {
                          txt_fDate_Duocpham.text =
                              CommonFunts.toDateTime(firstDayOfMonth);
                          txt_tDate_Duocpham.text =
                              CommonFunts.toDateTime(dtNow);
                        }
                        getTongHop();
                      },
                      child: textTemplate(
                          title: filter_thoigian[3], color: Colors.white)),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Wrap _filterTongHop(RxInt indexFilter) {
    return Wrap(
      spacing: 5,
      children: [
        FilterChip(
            selected: indexFilter.value == 0,
            selectedColor: Colors.green,
            backgroundColor: CommonConsts.prkColor,
            label: textTemplate(title: 'Hôm qua', color: Colors.white),
            onSelected: (value) {
              indexFilter.value = 0;
            }),
        FilterChip(
            selected: indexFilter.value == 1,
            selectedColor: Colors.green,
            backgroundColor: CommonConsts.prkColor,
            label: textTemplate(title: 'Hôm nay', color: Colors.white),
            onSelected: (value) {
              indexFilter.value = 1;
            }),
        FilterChip(
            selected: indexFilter.value == 2,
            selectedColor: Colors.green,
            backgroundColor: CommonConsts.prkColor,
            label: textTemplate(title: 'Tuần này', color: Colors.white),
            onSelected: (value) {
              indexFilter.value = 2;
            }),
        FilterChip(
            selected: indexFilter.value == 3,
            selectedColor: Colors.green,
            backgroundColor: CommonConsts.prkColor,
            label: textTemplate(title: 'Tháng này', color: Colors.white),
            onSelected: (value) {
              indexFilter.value = 3;
            })
      ],
    );
  }

  _buildTextNgayKham(BuildContext context, TextEditingController txtCtrler) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Container(
        width: 100,
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 40,
                decoration: CommonConsts.decirBorderTextField,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: TextFormField(
                      decoration: InputDecoration(
                        enabledBorder:
                            OutlineInputBorder(borderSide: BorderSide.none),
                        focusedBorder:
                            OutlineInputBorder(borderSide: BorderSide.none),
                      ),
                      controller: txtCtrler,
                      style:
                          TextStyle(color: CommonConsts.prkColor, fontSize: 12),
                      textAlign: TextAlign.center,
                      readOnly: true,
                      onTap: () {
                        showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(DateTime.now().year + 10))
                            .then((value) async {
                          if (value != null) {
                            txtCtrler.text = CommonFunts.toDateTime(value);
                          }
                        });
                      }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
