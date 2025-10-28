import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/DatLich/edit_datLich_BS_View.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class lichHenBS_View extends StatefulWidget {
  lichHenBS_View({Key? key}) : super(key: key);

  @override
  State<lichHenBS_View> createState() => _lichHenBS_ViewState();
}

class _lichHenBS_ViewState extends State<lichHenBS_View> {
  final listLichHen = [].obs;

  final selectIndex = 0.obs;
  SignIn_Controller sign = Get.find();
  @override
  Widget build(BuildContext context) {
    if (Get.arguments != null) {
      listLichHen.value = Get.arguments;
      // var listNotifi =
      //     listLichHen.where((element) => element['notifi'] == true);
      //cập nhật tắt hết notifi
    }
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              flexibleSpace: Container(decoration: CommonConsts.decorAppbar),
              title: Text(
                'Lịch hẹn',
                style:
                    CommonConsts.TextStyle_Font01.copyWith(color: Colors.white),
              ),
              centerTitle: true,
            ),
            body: Obx(() => Padding(
                  padding: const EdgeInsets.only(top: 10, left: 3, right: 3),
                  child: ListView.builder(
                      itemCount: listLichHen.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: _buildItemLichHen(listLichHen[index]),
                        );
                      }),
                ))));
  }

  Widget _buildItemLichHen(dynamic dataList) {
    final data = {}.obs;
    data.value = dataList;
    return Padding(
      padding: const EdgeInsets.only(left: 5.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(10)),
          border:
              Border.all(width: 1, color: Color.fromARGB(255, 164, 220, 141)),
        ),
        width: Get.width * 0.7,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 5),
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(width: 1.0, color: Colors.green))),
                  width: Get.width,
                  height: 25,
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 0,
                          child: Obx(() => Text(
                                'Ngày: ' +
                                    CommonFunts.toDateTime(data['apmt_date'],
                                        formatDate: 'dd/MM/yyyy'),
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(color: CommonConsts.prkColor),
                              )),
                        ),
                        Spacer(),
                        Obx(() => Visibility(
                            visible:
                                data['done'] == false && data['edit'] == true,
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: InkWell(
                                child: Icon(
                                  FontAwesomeIcons.marker,
                                  color: Colors.blue,
                                  size: 20,
                                ),
                                onTap: () async {
                                  if (!Get.isRegistered<PhongKhamController>())
                                    Get.put(PhongKhamController());
                                  PhongKhamController pkctrl = Get.find();
                                  var res = await pkctrl.Get_Sche002(
                                      scheId: data['id']);
                                  if (res.Succeeded) {
                                    Map dt = CommonFunts.convertTolowerAllkeys(
                                        res.Data[0]);
                                    if (dt.length > 0) {
                                      if (dt['done'] == false) {
                                        await Get.to(
                                            () => edit_datLich_BS_View(),
                                            arguments: data);
                                        if (!Get.isRegistered<
                                            Patient_Controler>())
                                          Get.put(Patient_Controler());
                                        Patient_Controler ptCtrl = Get.find();
                                        var resF = await ptCtrl
                                            .Get_Sche002byUserDoctor();
                                        if (resF.Succeeded) {
                                          var lstF = CommonFunts.TolowerAllkeys(
                                              resF.Data as List);
                                          var firsExist = lstF
                                              .where((element) =>
                                                  element['id'] == data['id'])
                                              .first;
                                          if (firsExist != null) {
                                            data.value = firsExist;
                                            dataList = firsExist;
                                          }
                                        }
                                      } else {
                                        messageBox.show_nackbar(
                                            message:
                                                'Lịch hẹn đã được xử lý, vui lòng liên hệ phòng khám!');

                                        data['done'] = true;
                                      }
                                    }
                                  }
                                },
                              ),
                            ))),
                        Obx(() => Visibility(
                            visible:
                                data['done'] == false && data['edit'] == true,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  bottom: 8.0, left: 10.0),
                              child: InkWell(
                                child: Icon(
                                  FontAwesomeIcons.trashCan,
                                  color: Colors.red,
                                ),
                                onTap: () async {
                                  if (!Get.isRegistered<PhongKhamController>())
                                    Get.put(PhongKhamController());
                                  PhongKhamController pkctrl = Get.find();
                                  var res = await pkctrl.Get_Sche002(
                                      scheId: data['id']);
                                  if (res.Succeeded) {
                                    Map dt = CommonFunts.convertTolowerAllkeys(
                                        res.Data[0]);
                                    if (dt.length > 0) {
                                      if (dt['done'] == false) {
                                        messageBox.default_YesNoAlert(
                                            title: keyLang.a_53_Thong_Bao.tr,
                                            Content: textTemplate(
                                                title:
                                                    'Bạn muốn hủy lịch hẹn?'),
                                            YesClick: () async {
                                              res =
                                                  await pkctrl.DelLogic_Sche002(
                                                      scheId: data['id']);
                                              if (res.Succeeded) {
                                                messageBox.show_nackbar(
                                                    message:
                                                        'Hủy lịch hẹn thành công',
                                                    iconwarning:
                                                        TypeIconWarning.info);

                                                listLichHen.remove(dataList);
                                                data['logicdel'] = true;
                                                data['done'] = true;
                                                Get.back();
                                              }
                                              Get.back();
                                            },
                                            NoClick: () {
                                              Get.back();
                                            });
                                      } else {
                                        messageBox.show_nackbar(
                                            message:
                                                'Lịch hẹn đã được xử lý, vui lòng liên hệ phòng khám!');
                                        data['done'] = true;
                                      }
                                    }
                                  }
                                },
                              ),
                            )))
                      ]),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Obx(() => Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('Khách hàng: ' + (data['ptnname']),
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(
                                      color: data['done'] == true
                                          ? CommonConsts.prkColor
                                          : Color.fromARGB(255, 243, 100, 33))),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Giờ hẹn: ',
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: CommonConsts.prkColor)),
                          Text(
                            CommonFunts.toTime(data['apmt_time'],
                                formatDate: 'HH:mm'),
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: Colors.blue),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Yêu cầu: ',
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: CommonConsts.prkColor)),
                          Expanded(
                            child: Text(
                              data['request'] ?? '',
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: Colors.blue),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              softWrap: false,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Triệu chứng:',
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: CommonConsts.prkColor)),
                          Expanded(
                            child: Text(data['symptom'] ?? '',
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(color: Colors.blue)),
                          ),
                        ],
                      ),
                    ],
                  )),
            )
          ],
        ),
      ),
    );
  }
}
