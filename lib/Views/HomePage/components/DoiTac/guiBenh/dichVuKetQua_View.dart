import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/DoiTac/guiBenh/resultKinhLac_DoiTac_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/DoiTac/guiBenh/resultServiceXetNghiem_DoiTac_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/DoiTac/guiBenh/resultService_DoiTac_View.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:get/get.dart';

class dichVuKetQua_View extends StatelessWidget {
  dichVuKetQua_View({Key? key}) : super(key: key);
  final lstDichVu = [].obs;
  getListDichVu() {
    if (Get.arguments['lstsche003_dvl'] is List) {
      lstDichVu
          .addAll(CommonFunts.TolowerAllkeys(Get.arguments['lstsche003_dvl']));
    }
    if (Get.arguments['lstsche003_dvxn'] is List) {
      lstDichVu
          .addAll(CommonFunts.TolowerAllkeys(Get.arguments['lstsche003_dvxn']));
    }
  }

  @override
  Widget build(BuildContext context) {
    getListDichVu();
    return SafeArea(
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Kết quả dịch vụ'),
        body: Padding(
          padding: const EdgeInsets.all(5),
          child: ListView.builder(
              itemCount: lstDichVu.length,
              itemBuilder: (context, index) {
                var data = lstDichVu[index];
                return Container(
                  decoration: CommonConsts.decorItemList(),
                  margin: const EdgeInsets.only(bottom: 5),
                  child: ListTile(
                    title: Text(
                      data['sempacknamevn'] ?? data['sernamevn'],
                      style: CommonConsts.TextStyle_titileListView.copyWith(
                          color: CommonConsts.prkColor),
                    ),
                    subtitle: Visibility(
                        visible: data['sernamevn'] == 'Xét nghiệm',
                        child: textTemplate(
                            title:
                                'Số lượng: ' + data['total_service'].toString(),
                            color: Colors.brown,
                            fontsize: 13)),
                    trailing: data['isreport'] == true
                        ? OutlinedButton(
                            onPressed: () {
                              if (data['isreport'] == true) {
                                if ((data as Map).containsKey('grptype')) {
                                  if (data['grptype'] == 4) {
                                    Get.to(() => resultKinhLac_DoiTac_View(),
                                        arguments: data);
                                  } else if (data['sernamevn'] !=
                                      'Xét nghiệm') {
                                    Get.to(() => resultService_DoiTac_View(),
                                        arguments: data);
                                  } else if (data['sernamevn'] ==
                                      'Xét nghiệm') {
                                    Get.to(
                                        () =>
                                            resultServiceXetNghiem_DoiTac_View(),
                                        arguments: data);
                                  }
                                }
                              }
                            },
                            style:
                                OutlinedButton.styleFrom(side: BorderSide.none),
                            child: wg_trailingDetail(
                                witdth: 90,
                                detailText: 'Kết quả',
                                color: CommonConsts.prkColor,
                                icon: Icon(
                                  Icons.view_timeline_outlined,
                                  color: Colors.blue,
                                  size: 25,
                                )),
                          )
                        : Text(''),
                  ),
                );
              }),
        ),
      ),
    );
  }
}
