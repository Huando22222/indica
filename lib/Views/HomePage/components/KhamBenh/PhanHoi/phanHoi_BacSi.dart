import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiController.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/PhanHoi/traoDoiPhanHoi_BacSi.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/lichSuDungThuoc_BenhNhan.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class phanHoi_BacSi_View extends StatelessWidget {
  phanHoi_BacSi_View({Key? key}) : super(key: key);
  final listMucPhanHoi = [].obs;
  final listPagePhanHoi = [].obs;
  final listDoctor = <dynamic>[].obs;
  final bsCltr = Get.put(bacSiContrller());
  final selectIndex = 0.obs;
  final selectDoctor = false.obs;
  final listDinhKem = [].obs;
  final grpMucPhanHoi = 0.obs;
  final ClassLichSuToaThuoc = lichSuDungThuoc_BenhNhan();
  // final listImageAttach = [].obs;
  final imagePiker = ImagePicker();
  final txtTieuDe = TextEditingController();
  final txtNoiDung = TextEditingController();
  final PhongKhamController pkCtrler = Get.find();
  final khamBenhController kbCtrler = Get.find();
  final pageIndex = 0.obs;
  final pageSzie = 10.obs;
  final textPaging = ''.obs;
  DateTime tBegin = DateTime.now();
  final TextEditingController txtDate = TextEditingController();

  Future<List<dynamic>> get_Med002(String mepid) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);

    var res = await kbCtrler.Get_ListMED002ByMEPID_ForView(mepid: mepid);
    if (res.Succeeded) {
      CommonConsts.showdismiss();
      var listRes = CommonFunts.TolowerAllkeys(res.Data as List);
      return listRes;
    }
    CommonConsts.showdismiss();
    return [];
  }

  Future<bool> Insert_FeedBackTopic() async {
    if (txtTieuDe.text == '') {
      messageBox.show_nackbar(message: 'Tiêu đề không được rỗng');
      return false;
    }
    if (txtNoiDung.text == '') {
      messageBox.show_nackbar(message: 'Nội dung không được rỗng');
      return false;
    }
    var empid = '';
    if (selectDoctor.value) {
      empid = listDoctor[selectIndex.value]['empid'];
    }
    String _tBegin = CommonFunts.toDateTime(tBegin, formatDate: 'HH:mm:ss');
    String _tEnd =
        CommonFunts.toDateTime(DateTime.now(), formatDate: 'HH:mm:ss');
    List<Map> att = [];
    if (listDinhKem.length > 0) {
      for (var item in listDinhKem) {
        String img = item['imageSource'].toString();
        Map it = {
          "atT_ID": "",
          "tkcid": "",
          "atT_TYPE": item['typeAtt'],
          "mepid": item['mepid'],
          "atT_IMAGE": item['imageSource'] == null ? null : img
        };
        // if (it['imageSource'] != null) print(it['imageSource']);
        att.add(it);
      }
    }
    CommonConsts.showWaitData(keyLang.a_71_Cap_nhat_du_lieu.tr);
    var res = await pkCtrler.Insert_FeedBackTopic(
        topicTitle: txtTieuDe.text,
        tbegin: _tBegin,
        tend: _tEnd,
        content: txtNoiDung.text,
        empid: empid,
        attacth: att);
    if (res.Succeeded) {
      Get.back();
      CommonConsts.showdismiss();
      messageBox.show_nackbar(
          message: keyLang.a_64_cap_nhat_thanh_cong.tr,
          iconwarning: TypeIconWarning.info);
      GetFeedback();
      return true;
    } else {
      CommonConsts.showdismiss();
      messageBox.show_nackbar(message: 'Cập nhật thất bại');
      return false;
    }
  }

  GetFeedback() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await pkCtrler.Get_FeedbackForDoctor();
    if (res.Succeeded) {
      CommonConsts.showdismiss();
      listMucPhanHoi.value = CommonFunts.TolowerAllkeys(res.Data);

      for (var item in listMucPhanHoi) {
        if (item['attach'] != null) {
          var itemtmp = [].obs;
          for (var it in item['attach']) {
            it = CommonFunts.convertTolowerAllkeys(it);
            itemtmp.add(it);
          }
          (item as Map).remove('attach');
          Map<String, dynamic> newMap = {'attach': itemtmp};
          item.addAll(newMap);
        }
      }
      if (listMucPhanHoi.length > 0) {
        pageSzie.value = (listMucPhanHoi.length > pageSzie.value
            ? pageSzie.value
            : listMucPhanHoi.length);
        int phanDu = (listMucPhanHoi.length % pageSzie.value);
        int total = (listMucPhanHoi.length / pageSzie.value).floor();
        textPaging.value = "1/" + (phanDu > 0 ? total + 1 : total).toString();
        listPagePhanHoi
            .addAll(listMucPhanHoi.getRange(pageIndex.value, pageSzie.value));
      }
    }

    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    ClassLichSuToaThuoc.getListExDateToaThuoc();
    GetFeedback();
    txtDate.text = CommonFunts.toDateTime(DateTime.now());
    return SafeArea(
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Phản hồi'),
        body: Column(
          children: [
            Expanded(
              child: Obx(() => Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: ListView.builder(
                        itemCount: listPagePhanHoi.length,
                        itemBuilder: (context, index) {
                          var item = listPagePhanHoi[index];
                          return itemListMucPhanHoi(item, index);
                        }),
                  )),
            ),
            Container(
              width: Get.width,
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                      onPressed: () {
                        int firstNum =
                            int.parse(textPaging.value.split('/')[0]);
                        if (firstNum > 1) {
                          int newNum = firstNum - 1;
                          textPaging.value = newNum.toString() +
                              '/' +
                              textPaging.value.split('/')[1];
                          listPagePhanHoi.clear();
                          int firstIndex = newNum - 1;
                          int lastIndex = listMucPhanHoi.length >
                                  (firstIndex * pageSzie.value) + pageSzie.value
                              ? (firstIndex * pageSzie.value) + pageSzie.value
                              : listMucPhanHoi.length;
                          listPagePhanHoi.addAll(listMucPhanHoi.getRange(
                              firstIndex * pageSzie.value, lastIndex));
                        }
                      },
                      icon: Icon(
                        FontAwesomeIcons.caretLeft,
                        color: Colors.blue,
                        size: 30,
                      )),
                  Obx(() => Text(textPaging.value,
                      style: CommonConsts.TextStyle_Font01.copyWith(
                          color: Colors.blue, fontSize: 18))),
                  IconButton(
                      onPressed: () {
                        int firstNum =
                            int.parse(textPaging.value.split('/')[0]);
                        int secondNum =
                            int.parse(textPaging.value.split('/')[1]);
                        if (firstNum < secondNum) {
                          int newNum = firstNum + 1;
                          textPaging.value = newNum.toString() +
                              '/' +
                              textPaging.value.split('/')[1];
                          listPagePhanHoi.clear();
                          int lastIndex = (listMucPhanHoi.length -
                                      (firstNum * pageSzie.value)) >
                                  pageSzie.value
                              ? (firstNum * pageSzie.value) + pageSzie.value
                              : listMucPhanHoi.length;
                          listPagePhanHoi.addAll(listMucPhanHoi.getRange(
                              firstNum * pageSzie.value, lastIndex));
                        }
                      },
                      icon: Icon(
                        FontAwesomeIcons.caretRight,
                        color: Colors.blue,
                        size: 30,
                      ))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget itemListMucPhanHoi(item, int index) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
              color: Colors.blue,
              gradient: new LinearGradient(colors: [
                Color.fromARGB(255, 211, 224, 238).withOpacity(0.5),
                Colors.white,
                Colors.greenAccent.withOpacity(0.5)
              ], begin: Alignment.bottomCenter, end: Alignment.topCenter),
              borderRadius: BorderRadius.all(Radius.circular(8)),
              border:
                  Border.all(width: 0.5, color: Colors.green.withOpacity(0.5))),
          height: item['attach'].length > 0 ? 235 : Get.height * 0.19,
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    item['topic_titile'],
                    style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                        color: Colors.brown, fontSize: 16),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      Get.to(() => traoDoiPhanHoi_BacSi_View(),
                          arguments: item);
                    },
                    child: Row(
                      children: [
                        Icon(
                          FontAwesomeIcons.comments,
                          color: Colors.blue,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 3.0),
                          child: CircleAvatar(
                            backgroundColor: Colors.blue,
                            radius: item['numconversation'] > 0 ? 12 : 0,
                            child: textTemplate(
                                title: item['numconversation'] > 0
                                    ? item['numconversation'].toString()
                                    : '',
                                fontsize: 15,
                                color: Colors.white),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
              Row(
                children: [
                  SizedBox(
                    height: Get.height * 0.07,
                    width: Get.width * 0.90,
                    child: InkWell(
                      onDoubleTap: () {
                        Get.dialog(Dialog(
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Column(
                                children: [
                                  TextField(
                                    style: CommonConsts.TextStyle_Font01_Regular
                                        .copyWith(color: CommonConsts.prkColor),
                                    readOnly: true,
                                    decoration: CommonConsts.textDecor,
                                    maxLines: null,
                                    controller: TextEditingController(
                                        text: item['inform_text'].toString()),
                                  ),
                                  TextButton(
                                      onPressed: () {
                                        Get.back();
                                      },
                                      child: Text(
                                        'Đóng lại',
                                        style: CommonConsts
                                                .TextStyle_Font01_Regular
                                            .copyWith(
                                                color: CommonConsts.prkColor),
                                      ))
                                ],
                              ),
                            ),
                          ),
                        ));
                      },
                      child: Text(item['inform_text'],
                          overflow: TextOverflow.ellipsis,
                          maxLines: 3,
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: CommonConsts.prkColor, fontSize: 16)),
                    ),
                  ),
                ],
              ),
              Spacer(),
              if (item['attach'].length > 0) itemListAttach(index),
              Visibility(
                visible: item['ptnname'] != null,
                child: Row(
                  children: [
                    Text(
                      'Người tạo: ' + item['ptnname'],
                      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                          color: Color.fromARGB(255, 117, 38, 26),
                          fontStyle: FontStyle.italic),
                    ),
                    Spacer(),
                    Text(
                      CommonFunts.toDateTime(item['created_at'].toString(),
                          formatDate: 'HH:mm dd/MM/yyyy'),
                      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                          color: Color.fromARGB(255, 117, 38, 26),
                          fontStyle: FontStyle.italic),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  Column itemListAttach(int index) {
    try {
      int indexF = int.parse(textPaging.value.split('/')[0]);

      index = ((indexF - 1) * pageSzie.value) + index;
    } catch (e) {}

    return Column(
      children: [
        Row(
          children: [
            Text(
              'Đính kèm:',
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: CommonConsts.prkColor),
            ),
          ],
        ),
        Container(
          width: Get.width,
          height: Get.height * 0.12,
          child: Obx(() => Padding(
                padding: const EdgeInsets.all(3.0),
                child: Container(
                  decoration: CommonConsts.decorBoxBorder,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: (listMucPhanHoi[index]['attach'] as List).length,
                    itemBuilder: (context, itIndex) {
                      var it =
                          (listMucPhanHoi[index]['attach'] as List)[itIndex];

                      return it['att_type'] == 0
                          ? _itemViewDonThuoc(it)
                          : _itemViewImage(it);
                    },
                  ),
                ),
              )),
        ),
      ],
    );
  }

  Container _itemViewDonThuoc(it) {
    return Container(
      width: Get.height * 0.12,
      height: Get.height * 0.12,
      child: Container(
        color: Color.fromARGB(255, 224, 224, 224).withOpacity(0.3),
        child: InkWell(
          onDoubleTap: () async {
            var listThuoc = await get_Med002(it['mepid'].toString());
            if (listThuoc.length > 0) {
              Get.dialog(Dialog(
                child: Container(
                  width: Get.width,
                  height: Get.height * 0.6,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: Column(
                        children: [
                          Container(
                              height: Get.height * 0.54,
                              child:
                                  ClassLichSuToaThuoc.showToaThuoc(listThuoc)),
                          TextButton(
                              onPressed: () {
                                Get.back();
                              },
                              child: Text(
                                'Đóng lại',
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(color: CommonConsts.prkColor),
                              ))
                        ],
                      ),
                    ),
                  ),
                ),
              ));
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Mã đơn thuốc:',
                style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                    color: Colors.brown, fontSize: 14),
              ),
              Text(it['mepid'].toString().substring(4),
                  style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                      color: CommonConsts.prkColor, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }

  InkWell _itemViewImage(it) {
    return InkWell(
      onDoubleTap: () {
        Get.dialog(Dialog(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                children: [
                  CommonFunts.imageFromBase64String_sta(
                    it['att_image'].toString(),
                  ),
                  TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        'Đóng lại',
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: CommonConsts.prkColor),
                      ))
                ],
              ),
            ),
          ),
        ));
      },
      child: Container(
        height: Get.height * 0.12,
        width: Get.height * 0.12,
        child: it['att_image'] != null
            ? SizedBox(
                width: Get.height * 0.12,
                height: Get.height * 0.12,
                child: CommonFunts.imageFromBase64String_sta(
                  it['att_image'].toString(),
                ),
              )
            : Text(''),
      ),
    );
  }

  Widget _buildItemLstViewBSSmall(
      {required Map<String, dynamic> data,
      required int index,
      required Function()? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                children: [
                  ClipOval(
                    child: Container(
                      child: data["emppic"] == null
                          ? Image.asset(
                              AppImage.logoFomes,
                              width: 60,
                              height: 60,
                            )
                          : SizedBox(
                              child: CommonFunts.imageFromBase64String_sta(
                                  data["emppic"].toString(),
                                  fit: BoxFit.fill),
                              width: 55,
                              height: 60,
                            ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Column(
                    children: [
                      Visibility(
                        visible: data["empqual"] != '',
                        child: Text(
                          data["empqual"],
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: Color.fromARGB(255, 20, 105, 174),
                              fontSize: 12),
                          softWrap: false,
                          overflow: TextOverflow.fade,
                        ),
                      ),
                      Text(
                        data["emptitle"] + " " + data["empname"],
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: Color.fromARGB(255, 20, 105, 174),
                            fontSize: 12),
                        softWrap: false,
                        overflow: TextOverflow.fade,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Obx(() => Visibility(
                visible: (index == selectIndex.value) && selectDoctor.value,
                child: Positioned(
                    right: 20,
                    child: Icon(
                      Icons.check_box_rounded,
                      color: Color.fromARGB(255, 26, 120, 29),
                    )),
              )),
        ],
      ),
    );
  }

  void showDiaglog_Attacth() {
    tBegin = DateTime.now();
    Get.dialog(
        GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus!.unfocus(),
          child: Container(
            width: Get.width * 0.9,
            height: Get.height * 0.7,
            child: AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadiusDirectional.all(Radius.circular(10))),
              // title: const Text('Thêm mục phản hồi'),
              content: SingleChildScrollView(
                child: Container(
                  width: Get.width * 0.9,
                  height: Get.height * 0.7,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          textTemplate(title: 'Tiêu đề'),
                        ],
                      ),
                      TextField(
                        decoration: CommonConsts.textDecor,
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: CommonConsts.prkColor),
                        maxLines: 1,
                        controller: txtTieuDe,
                      ),
                      textField_autosize(
                          lable: 'Nội dung phản hồi',
                          width: Get.width * 0.7,
                          maxline: 4,
                          txtController: txtNoiDung),
                      Row(
                        children: [
                          textTemplate(title: 'Người tư vấn'),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Container(
                            height: 120,
                            decoration: CommonConsts.decorIconMain(),
                            child: Obx(() => ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemCount: listDoctor.length,
                                  itemBuilder: (context, index) {
                                    return _buildItemLstViewBSSmall(
                                        data: listDoctor[index],
                                        index: index,
                                        onTap: () async {
                                          FocusManager.instance.primaryFocus!
                                              .unfocus();
                                          if (selectIndex == index) {
                                            selectDoctor.value =
                                                !selectDoctor.value;
                                          } else {
                                            selectDoctor.value = true;
                                          }
                                          selectIndex.value = index;
                                        });
                                  },
                                ))),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          textTemplate(title: 'Đính kèm'),
                          SizedBox(
                            width: 10,
                          ),
                          InkWell(
                            onTap: () {
                              FocusManager.instance.primaryFocus!.unfocus();
                              Get.dialog(
                                  Container(
                                    width: Get.width * 0.9,
                                    height: Get.height * 0.7,
                                    child: AlertDialog(
                                      title: textTemplate(title: 'Toa thuốc'),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusDirectional.all(
                                                  Radius.circular(10))),
                                      content: Container(
                                        width: Get.width * 0.9,
                                        height: Get.height * 0.7,
                                        child: ClassLichSuToaThuoc
                                            .buildLichSuToaThuoc_DinhKem(),
                                      ),
                                      actions: [
                                        TextButton(
                                            child: const Text("Đồng ý"),
                                            onPressed: () {
                                              listDinhKem.removeWhere(
                                                  (att) => att['typeAtt'] == 0);
                                              listDinhKem.addAll(
                                                  ClassLichSuToaThuoc
                                                      .listChooseDonThuoc);
                                              Get.back();
                                            }),
                                        TextButton(
                                            child: const Text("Bỏ qua"),
                                            onPressed: () {
                                              ClassLichSuToaThuoc
                                                  .listChooseDonThuoc
                                                  .clear();
                                              Get.back();
                                            }),
                                      ],
                                    ),
                                  ),
                                  barrierDismissible: false,
                                  barrierColor:
                                      Colors.green.shade300.withOpacity(0.3),
                                  transitionCurve: Curves.easeInOutQuad);
                            },
                            child: Row(
                              children: [
                                textTemplate(
                                    title: 'Đơn thuốc',
                                    style: CommonConsts.TextStyle_Font01_Regular
                                        .copyWith(
                                            color: Colors.green, fontSize: 14)),
                                Icon(
                                  FontAwesomeIcons.paperclip,
                                  color: Colors.green.shade300,
                                  size: 18,
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          InkWell(
                            onTap: () {
                              FocusManager.instance.primaryFocus!.unfocus();
                              showOptionChooseImage();
                            },
                            child: Row(
                              children: [
                                textTemplate(
                                    title: 'Hình ảnh',
                                    style: CommonConsts.TextStyle_Font01_Regular
                                        .copyWith(
                                            color: Colors.green, fontSize: 14)),
                                Icon(
                                  FontAwesomeIcons.paperclip,
                                  color: Colors.green.shade300,
                                  size: 18,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                      Container(
                          height: Get.height * 0.19,
                          child: Obx(() => ListView.builder(
                              itemCount: listDinhKem.length,
                              itemBuilder: (context, index) {
                                var item = listDinhKem[index];
                                return Container(
                                  height: 35,
                                  child: item['typeAtt'].toString() == '0'
                                      ? Stack(children: [
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Row(
                                                children: [
                                                  textTemplate(
                                                      title: 'Mã số: ',
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              fontSize: 14,
                                                              color: CommonConsts
                                                                  .prkColor)),
                                                  textTemplate(
                                                      title: item['mepid']
                                                          .toString()
                                                          .substring(4),
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              fontSize: 13,
                                                              color: Color
                                                                  .fromARGB(
                                                                      255,
                                                                      15,
                                                                      110,
                                                                      6))),
                                                  textTemplate(
                                                      title: ' Ngày: ',
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              fontSize: 14,
                                                              color: CommonConsts
                                                                  .prkColor)),
                                                  textTemplate(
                                                      title: CommonFunts
                                                          .toDateTime(
                                                              item['mepdoc']
                                                                  .toString()),
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              fontSize: 13,
                                                              color: Color
                                                                  .fromARGB(
                                                                      255,
                                                                      15,
                                                                      110,
                                                                      6))),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  textTemplate(
                                                      title: 'Kê đơn: ',
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              fontSize: 12,
                                                              color: CommonConsts
                                                                  .prkColor)),
                                                  textTemplate(
                                                      title: item['empname']
                                                          .toString(),
                                                      style: CommonConsts
                                                              .TextStyle_Font01_Regular
                                                          .copyWith(
                                                              fontSize: 12,
                                                              color: Color
                                                                  .fromARGB(
                                                                      255,
                                                                      193,
                                                                      124,
                                                                      14))),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Positioned(
                                              right: 0,
                                              child: IconButton(
                                                  onPressed: () {
                                                    listDinhKem.remove(item);
                                                  },
                                                  icon: Icon(
                                                    FontAwesomeIcons.trashCan,
                                                    color: Colors.red,
                                                    size: 22,
                                                  )))
                                        ])
                                      : Row(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 10),
                                              child: SizedBox(
                                                width: 35,
                                                height: 35,
                                                child: item['image'],
                                              ),
                                            ),
                                            Spacer(),
                                            IconButton(
                                                onPressed: () {
                                                  listDinhKem.remove(item);
                                                },
                                                icon: Icon(
                                                  FontAwesomeIcons.trashCan,
                                                  color: Colors.red,
                                                  size: 22,
                                                ))
                                          ],
                                        ),
                                );
                              }))),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                    child: const Text("Lưu"),
                    onPressed: () async {
                      var res = await Insert_FeedBackTopic();
                      if (res == true) {
                        ClassLichSuToaThuoc.listChooseDonThuoc.clear();
                        listDinhKem.clear();
                        // listImageAttach.clear();
                        txtNoiDung.text = '';
                        txtTieuDe.text = '';
                        selectDoctor.value = false;
                        selectIndex.value = 0;
                      } else {
                        CommonConsts.showdismiss();
                      }
                    }),
                TextButton(
                    child: const Text("Bỏ qua"),
                    onPressed: () {
                      ClassLichSuToaThuoc.listChooseDonThuoc.clear();
                      listDinhKem.clear();
                      //listImageAttach.clear();
                      txtNoiDung.text = '';
                      txtTieuDe.text = '';
                      selectDoctor.value = false;
                      selectIndex.value = 0;
                      Get.back();
                    }),
              ],
            ),
          ),
        ),
        barrierDismissible: false,
        barrierColor: Colors.green.shade300.withOpacity(0.3),
        transitionCurve: Curves.easeInOutQuad);
  }

  showOptionChooseImage() {
    Get.dialog(
        Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(width: 1, color: Colors.white)),
          child: Container(
            height: 200,
            width: Get.width * 0.7,
            child: Center(
              child: Container(
                width: Get.width * 0.6,
                child: Column(
                  children: [
                    Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          children: [
                            Text(
                              'Ảnh đại diện',
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: Colors.green, fontSize: 18),
                            ),
                          ],
                        )),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: () async {
                          try {
                            final XFile? pickedFile =
                                await imagePiker.pickImage(
                              source: ImageSource.camera,
                              imageQuality: 35,
                            );
                            Uint8List byteData =
                                await File(pickedFile!.path).readAsBytes();
                            String imageStr = base64Encode(byteData);
                            // print(imageStr);
                            listDinhKem.add({
                              'typeAtt': 1,
                              'image': Image.file(
                                File(pickedFile.path),
                              ),
                              'imageSource': imageStr,
                            });

                            Get.back();
                          } catch (e) {
                            print(e);
                          }
                        },
                        child: Row(children: [
                          Icon(
                            FontAwesomeIcons.cameraRetro,
                            color: Colors.blueAccent,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Chụp ảnh mới',
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: CommonConsts.prkColor),
                          ),
                        ]),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: () async {
                          try {
                            final List<XFile>? pickedFileList =
                                await imagePiker.pickMultiImage(
                              // maxWidth: 100,
                              // maxHeight: 100,
                              imageQuality: 35,
                            );

                            // listDinhKem.add({
                            //   'typeAtt': '1',
                            //   'image': Image.file(
                            //     File(pickedFileList![0].path),
                            //   )
                            // });
                            Uint8List byteData =
                                await File(pickedFileList![0].path)
                                    .readAsBytes();
                            String imageStr = base64Encode(byteData);
                            listDinhKem.add({
                              'typeAtt': 1,
                              'image': Image.file(
                                File(pickedFileList[0].path),
                              ),
                              'imageSource': imageStr,
                            });
                            Get.back();
                          } catch (e) {
                            print(e);
                          }
                        },
                        child: Row(children: [
                          Icon(
                            FontAwesomeIcons.images,
                            color: Colors.blueAccent,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Chọn ảnh từ thiết bị',
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: CommonConsts.prkColor),
                          ),
                        ]),
                      ),
                    ),
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                            onPressed: () {
                              Get.back();
                            },
                            child: textTemplate(title: 'Bỏ qua')),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
        barrierDismissible: false,
        barrierColor: Colors.green.shade300.withOpacity(0.3),
        transitionCurve: Curves.easeInOutQuad);
  }
}
