import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/KeDon/edit_kedon_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/KeDon/keDon_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';

class danhSachDonThoc_View extends StatelessWidget {
  danhSachDonThoc_View({Key? key}) : super(key: key);
  final lstToaThuoc = [].obs;
  dynamic reg2Item = 0.obs;
  get_DanhSachToaThuoc() async {
    khamBenhController kbCltr = Get.find();
    var res = await kbCltr.Get_ListMED002ByRegId(regid: reg2Item['regid']);
    if (res.Succeeded) {
      lstToaThuoc.value = CommonFunts.TolowerAllkeys(res.Data as List);
      return lstToaThuoc;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (reg2Item == 0) reg2Item = Get.arguments;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              textTemplate(
                title: 'Danh sách đơn thuốc',
                color: Colors.white,
              ),
              textTemplate(
                  title: reg2Item['ptnname'], color: Colors.white, fontsize: 18)
            ],
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                flex: 1,
                child: OutlinedButton(
                    style: CommonConsts.buttonOutlineStyle,
                    onPressed: () async {
                      await Get.to(() => keDon_View(), arguments: reg2Item);

                      Navigator.pop(context); // pop
                      Get.to(danhSachDonThoc_View(), arguments: reg2Item);
                    },
                    child: textTemplate(
                        title: 'Thêm toa thuốc', color: CommonConsts.prkColor)),
              ),
              Flexible(
                flex: 7,
                child: Container(
                    child: Obx(() => FutureBuilder(
                        future: get_DanhSachToaThuoc(),
                        builder:
                            (BuildContext context, AsyncSnapshot snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(
                                child: CircularProgressIndicator.adaptive());
                          } else if (snapshot.hasData) {
                            if (snapshot.data != null) {
                              return GroupedListView<dynamic, String>(
                                elements: lstToaThuoc,
                                groupBy: (element) =>
                                    "Bác sĩ kê đơn: " +
                                    element['empname'].toString() +
                                    '\r\nMã đơn: ' +
                                    element['mepid'].toString().substring(4),
                                groupHeaderBuilder: (dynamic item) {
                                  return _buildHeader(item, context);
                                },
                                itemBuilder: (context, dynamic element) =>
                                    _buildDeatail(element),
                                itemComparator: (item1, item2) => item1['mepid']
                                    .compareTo(item2['mepid']), // optional
                                useStickyGroupSeparators: true, // optional
                                floatingHeader: false, // optional
                                order: GroupedListOrder.ASC, // optional
                              );
                            } else {
                              return Text('No data');
                            }
                          } else {
                            return Text('No data');
                          }
                        }))),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(dynamic item, BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
          width: Get.width,
          decoration: CommonConsts.decorItemList(),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        SizedBox(
                          width: Get.width * 0.65,
                          height: 80,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                child: Row(
                                  children: [
                                    textTemplate(
                                        title: 'Kê đơn:',
                                        style: CommonConsts.TextStyle_Font01
                                            .copyWith(
                                                color: Colors.green,
                                                fontSize: 16)),
                                    SizedBox(
                                      width: (Get.width * 0.65) - 70,
                                      child: textTemplate(
                                          title: item['empname'],
                                          style: CommonConsts.TextStyle_Font01
                                              .copyWith(
                                                  color: CommonConsts.prkColor,
                                                  fontSize: 16)),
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
                                          style: CommonConsts
                                                  .TextStyle_Font01_Regular
                                              .copyWith(
                                                  color: Colors.green,
                                                  fontSize: 16)),
                                      textTemplate(
                                          title: item['mepid']
                                              .toString()
                                              .substring(4),
                                          style: CommonConsts
                                                  .TextStyle_Font01_Regular
                                              .copyWith(
                                                  color: CommonConsts.prkColor,
                                                  fontSize: 16)),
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
                                      style:
                                          CommonConsts.TextStyle_Font01_Regular
                                              .copyWith(
                                                  color: Colors.green,
                                                  fontSize: 16)),
                                  textTemplate(
                                      title: CommonFunts.toDateTime(
                                          item['mepreex'].toString()),
                                      style:
                                          CommonConsts.TextStyle_Font01_Regular
                                              .copyWith(
                                                  color: CommonConsts.prkColor,
                                                  fontSize: 16))
                                ],
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        Row(
                          children: [
                            IconButton(
                                onPressed: () async {
                                  if (item['exist_mex002'] == true) {
                                    messageBox.show_nackbar(
                                        message:
                                            'Đã có phiếu xuất cho đơn thuốc, không được chỉnh sửa');

                                    return;
                                  }
                                  await Get.to(() => edit_kedon_View(),
                                      arguments: item);
                                  //get_DanhSachToaThuoc();
                                  Navigator.pop(context); // pop
                                  Get.to(danhSachDonThoc_View(),
                                      arguments: reg2Item);
                                },
                                icon: Icon(
                                  FontAwesomeIcons.marker,
                                  color: Colors.green,
                                  size: 25,
                                )),
                            IconButton(
                                onPressed: () async {
                                  if (item['exist_mex002'] == true) {
                                    messageBox.show_nackbar(
                                        message:
                                            'Đã có phiếu xuất cho đơn thuốc, không được chỉnh sửa');

                                    return;
                                  }
                                  messageBox.default_YesNoAlert(
                                      title: keyLang.a_53_Thong_Bao.tr,
                                      Content: textTemplate(
                                          title: 'Bạn muốn xóa toa thuốc?'),
                                      YesClick: () async {
                                        khamBenhController kbCltr = Get.find();
                                        var res = await kbCltr.Delete_Mep(
                                            mepid: item['mepid']);
                                        if (res.Succeeded) {
                                          Get.back();
                                          Navigator.pop(context); // pop
                                          Get.to(danhSachDonThoc_View(),
                                              arguments: reg2Item);
                                          messageBox.show_nackbar(
                                              message:
                                                  'Xóa đơn thuốc thành công',
                                              iconwarning:
                                                  TypeIconWarning.info);
                                        } else {
                                          messageBox.show_nackbar(
                                              message:
                                                  'Xóa đơn thuốc không thành công',
                                              iconwarning:
                                                  TypeIconWarning.info);
                                        }
                                      },
                                      NoClick: () {
                                        Get.back();
                                      });
                                },
                                icon: Icon(
                                  FontAwesomeIcons.trashCan,
                                  color: Colors.red,
                                  size: 25,
                                ))
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )),
    );
  }

  Widget _buildDeatail(dynamic element) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Container(
          decoration: CommonConsts.decorItemListAllBorder(),
          child: ListTile(
            title: Row(
              children: [
                SizedBox(
                  width: Get.width * 0.65,
                  child: Text(
                    '- ' + element['namevn'],
                    style: CommonConsts.TextStyle_Font01.copyWith(
                        color: CommonConsts.prkColor),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        NumberFormat.decimalPattern()
                            .format(element['qtymin'] * element['dayuse']),
                        style: CommonConsts.TextStyle_titileListView.copyWith(
                            color: CommonConsts.prkColor),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Text(element['unitname'],
                            style:
                                CommonConsts.TextStyle_titileListView.copyWith(
                                    color: CommonConsts.prkColor)),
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
                            fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(element['guide'],
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: CommonConsts.prkColor,
                              fontStyle: FontStyle.italic))
                    ],
                  )
                ],
              ),
            ),
          )),
    );
  }
}
