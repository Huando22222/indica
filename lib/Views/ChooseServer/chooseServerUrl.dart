import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Controllers/Global/Glbal_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class chooseServerUrl extends StatelessWidget {
  chooseServerUrl({Key? key}) : super(key: key);
  final lstServer = [].obs;
  final showButtonUpdateServer = false.obs;
  getAllServerFomes() async {
    if (!Get.isRegistered<PhongKhamController>()) {
      Get.put(PhongKhamController());
    }
    PhongKhamController pkCtrl = Get.find();

    var res = await pkCtrl.Get_ListAllClinicManageByFomes();
    if (res.Succeeded) {
      lstServer.value = CommonFunts.TolowerAllkeys(res.Data);
    }
  }

  @override
  Widget build(BuildContext context) {
    getAllServerFomes();
    return SafeArea(
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Chọn phòng khám'),
        body: Column(
          children: [
            Obx(() => Visibility(
                visible: lstServer.length == 0 && showButtonUpdateServer.value,
                child: Center(
                  child: OutlinedButton(
                      style: CommonConsts.buttonOutlineStyle,
                      onPressed: () async {
                        var url = await Get.toNamed(CusRouteName.chooseUrlView);
                        if (url != '') {
                          var storage = GetStorage();
                          final url_Store = storage.read('url_Store');
                          if (url_Store != null) {
                            storage.remove('url_Store');
                          }
                          storage.write('url_Store', {'url_Store': url});
                          urlBase.url_Base = url;
                        } else {
                          messageBox.show_nackbar(
                              message: 'Tải lại máy chủ thất bại');
                        }
                      },
                      child: textTemplate(
                          title: 'Làm mới máy chủ',
                          color: CommonConsts.prkColor)),
                ))),
            Obx(() => Expanded(
                  child: ListView.builder(
                    itemCount: lstServer.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          decoration: CommonConsts.decorItemListAllBorder(),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Row(children: [
                              textTemplate(
                                  title: lstServer[index]['dcomname'] +
                                      ' (${lstServer[index]['dcomid']})',
                                  fontsize: 16),
                              Spacer(),
                              IconButton(
                                  onPressed: () {
                                    if (lstServer[index]['dcomid'] == '') {
                                      messageBox.show_nackbar(
                                          message: 'Mã server không hợp lệ');
                                      return;
                                    }
                                    try {
                                      final storage = GetStorage();
                                      final _DCOMID_main =
                                          storage.read('DCOMID_main');
                                      if (_DCOMID_main != null) {
                                        storage.remove('DCOMID_main');
                                      }
                                      storage.write('DCOMID_main', {
                                        'DCOMID_main': lstServer[index]
                                            ['dcomid'],
                                        'DCOM_type': lstServer[index]
                                            ['dcomtype'],
                                        'DCOM_name': lstServer[index]
                                            ['dcomname']
                                      });
                                      BottomNav_Controller navMain = Get.find();
                                      navMain.changeTabIndex(0);

                                      Get.offAllNamed((CusRouteName.mainPage));
                                    } catch (e) {}
                                  },
                                  icon: Icon(
                                    FontAwesomeIcons.rightToBracket,
                                    color: Colors.blue,
                                  ))
                            ]),
                          ),
                        ),
                      );
                    },
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
