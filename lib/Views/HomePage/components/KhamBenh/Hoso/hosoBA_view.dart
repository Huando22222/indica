import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/chiTietHoSo_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/Hoso/traCuuKQ_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/SucKhoe/chiSoCoThe_View.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:fomes_mobile/Consts/Fonts.dart';

class hosoBA_view extends StatelessWidget {
  hosoBA_view({Key? key}) : super(key: key);
  final indexSelect = 0.obs;
  final findDate = true.obs;
  final listHoSo = <dynamic>[].obs;
  final utils = CommonFunts();

  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();
  final TextEditingController txtPtnname = TextEditingController();
  final TextEditingController txtDate = TextEditingController();

  getListHoSo(String cond) async {
    indexSelect.value = 0;
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (!Get.isRegistered<khamBenhController>()) Get.put(khamBenhController());
    khamBenhController kbCltr = Get.find();
    if (findDate.value) {
      if (cond == "") {
        txtDate.text =
            DateFormat('dd/MM/yyyy').format(DateTime.now()).toString();
        var fDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).toString();
        var tDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).toString();
        var res = await kbCltr.Get_ListREG001(fDate: fDate, tDate: tDate);
        if (res.Succeeded) {
          listHoSo.value = (res.Data as List)
              .map((e) => CommonFunts.convertTolowerAllkeys(e))
              .toList();
        }
      } else {
        var res = await kbCltr.Get_ListREG001_byDate(date: cond);
        if (res.Succeeded) {
          listHoSo.value = (res.Data as List)
              .map((e) => CommonFunts.convertTolowerAllkeys(e))
              .toList();
        }
      }
    } else {
      var res = await kbCltr.Get_ListREG001_byPtnName(ptnname: cond);
      if (res.Succeeded) {
        listHoSo.value = (res.Data as List)
            .map((e) => CommonFunts.convertTolowerAllkeys(e))
            .toList();
      }
    }
    FocusManager.instance.primaryFocus?.unfocus();
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    Get.put(khamBenhController());
    getListHoSo('');
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            keyLang.a_95_HoSo.tr,
            style: CommonConsts.TextStyle_Font01.copyWith(
                color: Colors.white, fontSize: 22),
          ),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: CommonConsts.decorAppbar,
          ),
          actions: [
            IconButton(
                onPressed: () {
                  //Get.to(() => resultService_View());
                  if (listHoSo.length > 0)
                    Get.to(() => traCuuKQ_View(),
                        arguments: listHoSo[indexSelect.value]);
                },
                icon: Icon(
                  Icons.search,
                  size: 35,
                )),
            IconButton(
                onPressed: () {
                  if (listHoSo.length > 0) {
                    Get.to(() => chiSoCoThe_View(),
                        arguments: listHoSo[indexSelect.value]);
                  } else {
                    messageBox.show_nackbar(message: 'Chưa chọn khách hàng');
                  }
                },
                icon: Icon(
                  Icons.bar_chart_outlined,
                  size: 35,
                ))
          ],
        ),
        body: Column(
          children: [
            Container(
              height: 60,
              child: Form(
                key: frmKey,
                child: _buildFindBA(context),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Obx(
                  () => ListView.builder(
                    itemCount: listHoSo.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                        decoration: CommonConsts.decorItemList(),
                        child: Obx(
                          () => ListTile(
                            selected: index == indexSelect.value,
                            onTap: () {
                              indexSelect.value = index;
                            },
                            selectedColor: Colors.green,
                            title: Text(
                              listHoSo[index]["ptnname"],
                              style: CommonConsts.TextStyle_titileListView,
                            ),
                            subtitle: Text(
                                CommonFunts.toDateTime(
                                        listHoSo[index]["regdate"]) +
                                    "-" +
                                    listHoSo[index]["regid"].substring(4),
                                style:
                                    CommonConsts.TextStyle_SubtitileListView),
                            trailing: IconButton(
                                onPressed: () {
                                  Get.to(() => chiTietHoSo_View(),
                                      arguments: listHoSo[index]["regid"]);
                                },
                                icon: Icon(
                                  Icons.list,
                                  color: Colors.blue,
                                )),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFindBA(BuildContext context) {
    SignIn_Controller sign = Get.find();
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Obx(
                () => Visibility(
                  visible: !findDate.value,
                  child: Container(
                    width: Get.width - 50,
                    child: Row(
                      children: [
                        Text(
                          'Khách hàng',
                          style: TextStyle(
                              fontSize: 17,
                              color: Colors.blue,
                              fontFamily: Fonts.SourceSerifPro),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Expanded(
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black38, blurRadius: 1)
                                ]),
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: TextFormField(
                                controller: txtPtnname,
                                style: TextStyle(color: Colors.blue),
                                textAlign: TextAlign.center,
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none),
                                  suffix: IconButton(
                                    onPressed: () {
                                      getListHoSo(txtPtnname.text);
                                    },
                                    icon: Icon(
                                      Icons.search,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Obx(
                () => Expanded(
                  child: Visibility(
                    visible: findDate.value,
                    child: Row(
                      children: [
                        Container(
                          width: Get.width - 50,
                          child: Row(
                            children: [
                              Text(
                                'Ngày khám',
                                style: TextStyle(
                                    fontSize: 17,
                                    color: Colors.blue,
                                    fontFamily: Fonts.SourceSerifPro),
                              ),
                              SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                child: Container(
                                  height: 40,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.black38,
                                            blurRadius: 1)
                                      ]),
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 5),
                                    child: TextFormField(
                                        decoration: InputDecoration(
                                          enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide.none),
                                          focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide.none),
                                        ),
                                        controller: txtDate,
                                        style: TextStyle(color: Colors.blue),
                                        textAlign: TextAlign.center,
                                        readOnly: true,
                                        onTap: () {
                                          showDatePicker(
                                                  context: context,
                                                  initialDate: DateTime.now(),
                                                  firstDate: DateTime(2000),
                                                  lastDate: DateTime(
                                                      DateTime.now().year + 10))
                                              .then((value) async {
                                            if (value != null) {
                                              String date =
                                                  CommonFunts.toDateTime(value,
                                                      formatDate: "yyyy-MM-dd");
                                              txtDate.text =
                                                  CommonFunts.toDateTime(value);
                                              getListHoSo(date);
                                            }
                                          });
                                        }),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Visibility(
          visible: sign.roles.contains(Roles.Guest)
              ? false
              : sign.roles.contains(Roles.Doctor)
                  ? true
                  : false,
          child: SizedBox(
            width: 50,
            child: IconButton(
                onPressed: () {
                  findDate.value = !findDate.value;
                },
                icon: Obx(
                  () => Icon(
                      findDate.value
                          ? Icons.person_pin
                          : Icons.calendar_month_outlined,
                      color: Colors.blue),
                )),
          ),
        )
      ],
    );
  }

  SizedBox itemMenu(
      {required void Function()? onPressed, required String text}) {
    return SizedBox(
      height: 40,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Color.fromARGB(255, 12, 151, 17),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
              color: Color.fromARGB(255, 253, 234, 226),
              fontWeight: FontWeight.bold,
              fontSize: 16),
        ),
      ),
    );
  }
}
