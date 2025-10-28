import 'package:flutter/material.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../../Consts/CommonConsts.dart';
import '../../../../../Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import '../../../../../Utils/CommonFuntions.dart';
import '../../../../TemplateUI/Template_UI.dart';
import 'package:grouped_list/grouped_list.dart';

class chietKhau_doiTac_View extends StatelessWidget {
  chietKhau_doiTac_View({Key? key}) : super(key: key);
  final txt_tDate = TextEditingController();
  final txt_fDate = TextEditingController();
  final filter_thoigian = ['Hôm qua', 'Hôm nay', 'Tuần này', 'Tháng này'];
  final isChange = false.obs;
  @override
  Widget build(BuildContext context) {
    txt_fDate.text = CommonFunts.toDateTime(DateTime.now());
    txt_tDate.text = CommonFunts.toDateTime(DateTime.now());
    return SafeArea(
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Chiết khấu tạm tính'),
        body: Column(
          children: [
            buildFilterWidget(context, txt_tDate, txt_fDate),
            Obx(() => Visibility(
                  visible: isChange.value,
                  child: wg_noiDungChietKhau(
                      fromDate: txt_tDate.text, toDate: txt_fDate.text),
                ))
          ],
        ),
      ),
    );
  }

  Container buildFilterWidget(BuildContext context,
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
                      isChange.value = false;
                      isChange.value = true;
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
                        txt_fDate.text = CommonFunts.toDateTime(dt);
                        txt_tDate.text = CommonFunts.toDateTime(dt);
                        isChange.value = false;
                        isChange.value = true;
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
                        txt_fDate.text = CommonFunts.toDateTime(dt);
                        txt_tDate.text = CommonFunts.toDateTime(dt);
                        isChange.value = false;
                        isChange.value = true;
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
                        txt_fDate.text = CommonFunts.toDateTime(dtNow);
                        txt_tDate.text = CommonFunts.toDateTime(firstDayOfWeek);
                        isChange.value = false;
                        isChange.value = true;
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
                        txt_tDate.text =
                            CommonFunts.toDateTime(firstDayOfMonth);
                        txt_fDate.text = CommonFunts.toDateTime(dtNow);
                        isChange.value = false;
                        isChange.value = true;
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

class wg_noiDungChietKhau extends StatelessWidget {
  final fromDate;
  final toDate;
  wg_noiDungChietKhau({
    this.fromDate,
    this.toDate,
    Key? key,
  }) : super(key: key);

  final lstChietKhau = [].obs;
  Get_ChietKhau() async {
    if (!Get.isRegistered<PhongKhamController>())
      Get.put(PhongKhamController());
    PhongKhamController pkCtrl = Get.find();
    var res = await pkCtrl.Get_ChietKhau(
        CommonFunts.convertDateString(fromDate),
        CommonFunts.convertDateString(toDate));
    if (res.Succeeded) {
      lstChietKhau.value = CommonFunts.TolowerAllkeys(res.Data);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: FutureBuilder(
      future: Get_ChietKhau(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator.adaptive());
        } else {
          return Column(
            children: [
              Container(
                padding: EdgeInsets.only(left: 5),
                height: 40,
                child: Row(
                  children: [
                    textTemplate(
                        title: (lstChietKhau.length > 0
                            ? ('Tổng tiền chiết khấu:  ' +
                                NumberFormat.decimalPattern()
                                    .format(lstChietKhau[0]['totaldiscount']))
                            : ''),
                        color: CommonConsts.prkColor),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 15.0),
                  child: GroupedListView<dynamic, String>(
                    elements: lstChietKhau,
                    groupBy: (element) => element['condition'].toString(),
                    groupHeaderBuilder: (dynamic item) {
                      return _buildHeader(item, context);
                    },
                    itemBuilder: (context, dynamic element) =>
                        _buildDeatail(element),
                    itemComparator: (item1, item2) =>
                        item1['ptnid'].compareTo(item2['ptnid']), // optional

                    useStickyGroupSeparators: true, // optional
                    floatingHeader: false, // optional
                    order: GroupedListOrder.ASC, // optional
                  ),
                ),
              ),
            ],
          );
        }
      },
    ));
  }

  Widget _buildHeader(dynamic item, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5, left: 5, right: 5),
      child: Container(
        decoration: CommonConsts.decorBoxBorder,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            children: [
              textTemplate(title: item['condition'], color: Colors.brown),
              Spacer(),
              SizedBox(
                height: 35,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                            width: 75,
                            child: textTemplate(
                                title: 'Tổng tiền:',
                                color: Colors.brown,
                                fontsize: 13)),
                        textTemplate(
                            title: NumberFormat.decimalPattern()
                                .format(item['sumgrp']),
                            color: Colors.brown,
                            fontsize: 13),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                            width: 75,
                            child: textTemplate(
                                title: 'Chiết khấu:',
                                color: Colors.brown,
                                fontsize: 13)),
                        textTemplate(
                            title: NumberFormat.decimalPattern()
                                .format(item['discount']),
                            color: Colors.brown,
                            fontsize: 13),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeatail(dynamic element) {
    return Padding(
      padding: const EdgeInsets.only(left: 5.0),
      child: Row(
        children: [
          SizedBox(
              width: Get.width * 0.25,
              child: textTemplate(
                  title: element['ptnname'], color: CommonConsts.prkColor)),
          SizedBox(
            width: 5,
          ),
          SizedBox(
            width: Get.width * 0.2,
            child: textTemplate(
                title: CommonFunts.toDateTime(element['exdate'],
                    formatDate: 'dd/MM/yyyy'),
                color: Colors.green),
          ),
          SizedBox(
            width: 5,
          ),
          SizedBox(
              width: Get.width * 0.36,
              child: textTemplate(title: element['service'], fontsize: 11)),
          SizedBox(
            width: 5,
          ),
          Expanded(
              child: textTemplate(
                  title: NumberFormat.decimalPattern().format(element['total']),
                  fontsize: 13))
        ],
      ),
    );
  }
}
