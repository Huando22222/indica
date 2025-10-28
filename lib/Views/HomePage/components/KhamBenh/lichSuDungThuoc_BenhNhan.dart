import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:get/get.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';

class lichSuDungThuoc_BenhNhan {
  final listToaThuoc = [].obs;
  final selectIndexMepDate = 0.obs;
  final listExDateToaThuoc = [].obs;
  final listChooseDonThuoc = [].obs;
  final pntid = ''.obs;
  get_DanhSachToaThuoc() async {
    khamBenhController kbCltr = Get.find();
    if (listExDateToaThuoc.length <= 0) return;
    String mepDate = CommonFunts.toDateTime(
        listExDateToaThuoc[selectIndexMepDate.value]['mepdate'],
        formatDate: 'yyyy-MM-dd');
    var res =
        await kbCltr.Get_ListMED002ByDate(mepdate: mepDate, ptnid: pntid.value);
    if (res.Succeeded) {
      listToaThuoc.value = CommonFunts.TolowerAllkeys(res.Data as List);
      return listToaThuoc;
    }
  }

  getListExDateToaThuoc() async {
    if (!Get.isRegistered<Patient_Controler>()) Get.put(Patient_Controler());
    Patient_Controler ptCtrl = Get.find();
    var resDateToaThuoc = await ptCtrl.Get_LisMepDate(ptnId: pntid.value);
    if (resDateToaThuoc.Succeeded) {
      listExDateToaThuoc.value =
          CommonFunts.TolowerAllkeys(resDateToaThuoc.Data);
    }
    if (listExDateToaThuoc.length > 0) {
      get_DanhSachToaThuoc();
    }
  }

  Widget buildLichSuToaThuoc({double? height}) {
    return Visibility(
      visible: listExDateToaThuoc.length > 0,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
                height: 45,
                // color: Colors.blue,
                child: Obx(() => ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: listExDateToaThuoc.length,
                    itemBuilder: ((context, index) {
                      return _buildItemDate_Thuoc(
                          listExDateToaThuoc[index], index);
                    })))),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
                decoration: BoxDecoration(
                    //color: Colors.blueAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.all(Radius.circular(8.0))),
                height: height ?? Get.height * 0.6,
                child: _buildDanhSachToaThuoc()),
          )
        ],
      ),
    );
  }

  Widget buildLichSuToaThuoc_DinhKem() {
    return Visibility(
      visible: listExDateToaThuoc.length > 0,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
                height: 45,
                // color: Colors.blue,
                child: Obx(() => ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: listExDateToaThuoc.length,
                    itemBuilder: ((context, index) {
                      return _buildItemDate_Thuoc(
                          listExDateToaThuoc[index], index);
                    })))),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
                decoration: BoxDecoration(
                    //color: Colors.blueAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.all(Radius.circular(8.0))),
                height: Get.height * 0.5,
                child: _buildDanhSachToaThuoc_DinhKem()),
          )
        ],
      ),
    );
  }

  _buildItemDate_Thuoc(dynamic data, int index) {
    return InkWell(
      onTap: () {
        selectIndexMepDate.value = index;
        listToaThuoc.value = [];
        get_DanhSachToaThuoc();
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 15),
        child: Obx(() => Container(
              decoration: BoxDecoration(
                color: selectIndexMepDate.value == index
                    ? Colors.blue
                    : Colors.white,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.all(Radius.circular(10)),
                border: Border.all(width: 1, color: Colors.blue),
              ),
              width: 50,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    CommonFunts.toDateTime(data['mepdate'], formatDate: 'yyyy'),
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: selectIndexMepDate.value == index
                            ? Colors.white
                            : CommonConsts.prkColor,
                        fontSize: 14),
                  ),
                  Text(
                      CommonFunts.toDateTime(data['mepdate'],
                          formatDate: 'dd/MM'),
                      style: CommonConsts.TextStyle_Font01.copyWith(
                          color: selectIndexMepDate.value == index
                              ? Colors.white
                              : CommonConsts.prkColor)),
                ],
              ),
            )),
      ),
    );
  }

  Widget _buildDanhSachToaThuoc_DinhKem() {
    return Container(
        height: Get.height * 0.8,
        width: Get.width * 0.6,
        child: Obx(() => FutureBuilder(
            future: get_DanhSachToaThuoc(),
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator.adaptive());
              } else if (snapshot.hasData) {
                if (snapshot.data != null) {
                  return GroupedListView<dynamic, String>(
                    elements: listToaThuoc,
                    groupBy: (element) =>
                        "Bác sĩ kê đơn: " +
                        element['empname'].toString() +
                        '\r\nMã đơn: ' +
                        element['mepid'].toString().substring(4),
                    groupHeaderBuilder: (dynamic item) {
                      return _buildHeader(item,
                          width: (Get.width * 0.5),
                          fontSize: 13,
                          showCheck: true);
                    },

                    itemBuilder: (context, dynamic element) => _buildDeatail(
                        element,
                        width: Get.width * 0.3,
                        fontSize: 10),

                    order: GroupedListOrder.ASC, // optional
                  );
                } else {
                  return Text('No data');
                }
              } else {
                return Text('No data');
              }
            })));
  }

  Widget showToaThuoc(List<dynamic> toaThuoc) {
    return Container(
        height: Get.height * 0.8,
        width: Get.width * 0.6,
        child: GroupedListView<dynamic, String>(
          elements: toaThuoc,
          groupBy: (element) =>
              "Bác sĩ kê đơn: " +
              element['empname'].toString() +
              '\r\nMã đơn: ' +
              element['mepid'].toString().substring(4),
          groupHeaderBuilder: (dynamic item) {
            return _buildHeader(item,
                width: (Get.width * 0.55), fontSize: 13, showCheck: false);
          },

          itemBuilder: (context, dynamic element) =>
              _buildDeatail(element, width: Get.width * 0.3, fontSize: 10),

          order: GroupedListOrder.ASC, // optional
        ));
  }

  Widget _buildDanhSachToaThuoc() {
    return Container(
        height: Get.height * 0.8,
        child: Obx(() => FutureBuilder(
            future: get_DanhSachToaThuoc(),
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator.adaptive());
              } else if (snapshot.hasData) {
                if (snapshot.data != null) {
                  return GroupedListView<dynamic, String>(
                    elements: listToaThuoc,
                    groupBy: (element) =>
                        "Bác sĩ kê đơn: " +
                        element['empname'].toString() +
                        '\r\nMã đơn: ' +
                        element['mepid'].toString().substring(4),
                    groupHeaderBuilder: (dynamic item) {
                      return _buildHeader(item, width: (Get.width * 0.9));
                    },

                    itemBuilder: (context, dynamic element) =>
                        _buildDeatail(element, width: Get.width * 0.65),

                    // itemComparator: (item1, item2) =>
                    //     item1['mepid'].compareTo(item2['mepid']), // optional
                    //useStickyGroupSeparators: true, // optional
                    //floatingHeader: true, // optional
                    order: GroupedListOrder.ASC, // optional
                  );
                } else {
                  return Text('No data');
                }
              } else {
                return Text('No data');
              }
            })));
  }

  Widget _buildHeader(dynamic item,
      {required double width, double? fontSize, bool? showCheck}) {
    return Stack(children: [
      Container(
          decoration: CommonConsts.decorItemList(),
          child: Row(
            children: [
              Container(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            child: Row(
                              children: [
                                textTemplate(
                                    title: 'Kê đơn:',
                                    style:
                                        CommonConsts.TextStyle_Font01.copyWith(
                                            color: Colors.green,
                                            fontSize: fontSize ?? 16)),
                                SizedBox(
                                  width: width - 70,
                                  child: textTemplate(
                                      title: item['empname'],
                                      style: CommonConsts.TextStyle_Font01
                                          .copyWith(
                                              color: CommonConsts.prkColor,
                                              fontSize: fontSize ?? 16)),
                                )
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Row(
                                children: [
                                  textTemplate(
                                      title: 'Mã đơn: ',
                                      style:
                                          CommonConsts.TextStyle_Font01_Regular
                                              .copyWith(
                                                  color: Colors.green,
                                                  fontSize: fontSize ?? 16)),
                                  textTemplate(
                                      title:
                                          item['mepid'].toString().substring(4),
                                      style:
                                          CommonConsts.TextStyle_Font01_Regular
                                              .copyWith(
                                                  color: CommonConsts.prkColor,
                                                  fontSize: fontSize ?? 16)),
                                ],
                              ),
                              SizedBox(
                                width: 5,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              textTemplate(
                                  title: 'Tái khám: ',
                                  style: CommonConsts.TextStyle_Font01_Regular
                                      .copyWith(
                                          color: Colors.green,
                                          fontSize: fontSize ?? 16)),
                              textTemplate(
                                  title: CommonFunts.toDateTime(
                                      item['mepreex'].toString()),
                                  style: CommonConsts.TextStyle_Font01_Regular
                                      .copyWith(
                                          color: CommonConsts.prkColor,
                                          fontSize: fontSize ?? 16))
                            ],
                          ),
                          Visibility(
                            visible: item['mepsymp'].toString() != '' &&
                                item['mepsymp'].toString() != 'null',
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border(
                                      top: BorderSide(
                                          width: 1,
                                          color:
                                              Colors.green.withOpacity(0.5)))),
                              margin: const EdgeInsets.only(top: 3),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: width * 0.28,
                                    child: textTemplate(
                                        title: 'Triệu chứng: ',
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: Colors.green,
                                                fontSize: fontSize ?? 16)),
                                  ),
                                  SizedBox(
                                    width: width * 0.68,
                                    child: Text(item['mepsymp'].toString(),
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: CommonConsts.prkColor,
                                                fontSize: fontSize ?? 16)),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Visibility(
                            visible: item['mepdiag'].toString() != '' &&
                                item['mepdiag'].toString() != 'null',
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border(
                                      top: BorderSide(
                                          width: 1,
                                          color:
                                              Colors.green.withOpacity(0.5)))),
                              margin: const EdgeInsets.only(top: 3),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: width * 0.28,
                                    child: textTemplate(
                                        title: 'Chẩn đoán: ',
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: Colors.green,
                                                fontSize: fontSize ?? 16)),
                                  ),
                                  SizedBox(
                                    width: width * 0.68,
                                    child: Text(item['mepdiag'].toString(),
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: CommonConsts.prkColor)),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Visibility(
                            visible: item['mepnote'].toString() != '' &&
                                item['mepnote'].toString() != 'null',
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border(
                                      top: BorderSide(
                                          width: 1,
                                          color:
                                              Colors.green.withOpacity(0.5)))),
                              margin: const EdgeInsets.only(top: 3),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: width * 0.29,
                                    child: textTemplate(
                                        title: 'Lời dặn: ',
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: Colors.green,
                                                fontSize: fontSize ?? 16)),
                                  ),
                                  SizedBox(
                                    width: width * 0.68,
                                    child: Text(
                                        item['mepnote']
                                            .toString(), //item['mepnote'].toString()
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: CommonConsts.prkColor,
                                                fontSize: fontSize ?? 16)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )),
      showCheck ?? false == true
          ? Positioned(
              right: 5,
              child: Obx(() => Checkbox(
                    side: BorderSide(width: 0.8, color: Colors.green),
                    value: listChooseDonThuoc
                            .where((m) =>
                                m['mepid'].toString() ==
                                item['mepid'].toString())
                            .length >
                        0,
                    onChanged: (value) {
                      if (listChooseDonThuoc
                              .where((m) =>
                                  m['mepid'].toString() ==
                                  item['mepid'].toString())
                              .length ==
                          0) {
                        item['typeAtt'] = 0;
                        listChooseDonThuoc.add(item);
                      } else {
                        listChooseDonThuoc.remove(item);
                      }
                    },
                  )))
          : Center()
    ]);
  }

  Widget _buildDeatail(dynamic element,
      {required double width, double? fontSize}) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Container(
          decoration: CommonConsts.decorItemListAllBorder(),
          child: ListTile(
            title: Row(
              children: [
                SizedBox(
                  width: width,
                  child: Text(
                    '- ' + element['namevn'],
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: CommonConsts.prkColor, fontSize: fontSize),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        NumberFormat.decimalPattern().format(element['qtymin']),
                        style: CommonConsts.TextStyle_titileListView.copyWith(
                            color: CommonConsts.prkColor, fontSize: fontSize),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Text(element['unitname'],
                            style:
                                CommonConsts.TextStyle_titileListView.copyWith(
                                    color: CommonConsts.prkColor,
                                    fontSize: fontSize)),
                      )
                    ],
                  ),
                )
              ],
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        element['dosage'],
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: CommonConsts.prkColor,
                            fontStyle: FontStyle.italic,
                            fontSize: fontSize),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(element['guide'],
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: CommonConsts.prkColor,
                              fontStyle: FontStyle.italic,
                              fontSize: fontSize))
                    ],
                  )
                ],
              ),
            ),
          )),
    );
  }
}
