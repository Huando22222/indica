import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/KeDon/keDonThuoc_phongMach.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class danhSachDonThuoc_PhongMach extends StatelessWidget {
  danhSachDonThuoc_PhongMach({Key? key}) : super(key: key);
  final findDate = true.obs;
  final TextEditingController txtDate = TextEditingController();
  final TextEditingController txtPtnname = TextEditingController();
  final GlobalKey<FormState> frmKey = GlobalKey<FormState>();
  final lstDonThuoc = [].obs;
  final selectIndex = 0.obs;
  //khởi tạo
  init() {
    txtDate.text = DateFormat('dd/MM/yyyy').format(DateTime.now()).toString();
    txtPtnname.text = '';
  }

  @override
  Widget build(BuildContext context) {
    init();
    return SafeArea(
      child: Scaffold(
          body: Column(
        children: [
          appbar(),
          Expanded(
            child: body(context),
          )
        ],
      )),
    );
  }

  Column body(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 60,
          child: Form(
            key: frmKey,
            child: _buildFindBA(context),
          ),
        ),
        SizedBox(
          height: 50,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: OutlinedButton(
                    style: CommonConsts.buttonOutlineStyle,
                    onPressed: () {
                      Get.to(keDonThuoc_phongMach());
                    },
                    child: textTemplate(title: 'Thêm toa thuốc')),
              ),
            ],
          ),
        ),
        Expanded(
            child: ListView.builder(
                itemCount: lstDonThuoc.length,
                itemBuilder: ((context, index) {
                  return Container();
                })))
      ],
    );
  }

  Container appbar() {
    return Container(
      width: Get.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
              width: 50,
              child: InkWell(
                onTap: () async {
                  Get.back();
                },
                child: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 35,
                ),
              )),
          Expanded(
            child: Center(
              child: Text(
                'Đơn thuốc',
                style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                    color: Colors.white, fontSize: 22),
              ),
            ),
          ),
          SizedBox(
              width: 50,
              child: InkWell(
                onTap: () async {
                  findDate.value = true;
                  txtDate.text = DateFormat('dd/MM/yyyy')
                      .format(DateTime.now())
                      .toString();
                  CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
                  // await Get_listReg002();
                  CommonConsts.showdismiss();
                },
                child: Icon(
                  FontAwesomeIcons.clockRotateLeft,
                  color: Colors.white,
                ),
              ))
        ],
      ),
      height: 50,
      decoration: CommonConsts.decorAppbar,
    );
  }

  Widget _buildFindBA(BuildContext context) {
    SignIn_Controller sign = Get.find();
    return Row(
      children: [
        Container(
          width: Get.width * 0.80,
          child: Row(
            children: [
              Obx(
                () => Visibility(
                  visible: !findDate.value,
                  child: _buildTextTenKhachHang(),
                ),
              ),
              Obx(
                () => Expanded(
                  child: Visibility(
                    visible: findDate.value,
                    child: Row(
                      children: [_buildTextNgayKham(context)],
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
          child: Container(
            width: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                    onPressed: () {
                      findDate.value = !findDate.value;
                    },
                    icon: Obx(
                      () => Icon(
                        findDate.value
                            ? FontAwesomeIcons.user
                            : FontAwesomeIcons.calendarCheck,
                        color: Colors.blue,
                        size: 25,
                      ),
                    )),
              ],
            ),
          ),
        )
      ],
    );
  }

  _buildTextNgayKham(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: Get.width * 0.75,
        child: Row(
          children: [
            Text(
              'Ngày khám',
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: CommonConsts.prkColor),
            ),
            SizedBox(
              width: 8,
            ),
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
                      controller: txtDate,
                      style: TextStyle(color: Colors.blue),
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
                            // String date = CommonFunts.toDateTime(value,
                            //     formatDate: "yyyy-MM-dd");
                            txtDate.text = CommonFunts.toDateTime(value);
                            // Get_listReg002();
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

  _buildTextTenKhachHang() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: Get.width * 0.75,
        child: Row(
          children: [
            Text(
              'Khách hàng',
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: CommonConsts.prkColor),
            ),
            SizedBox(
              width: 8,
            ),
            Expanded(
              child: Container(
                height: 40,
                decoration: CommonConsts.decirBorderTextField,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextFormField(
                    controller: txtPtnname,
                    style: TextStyle(color: Colors.blue),
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      enabledBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      focusedBorder:
                          OutlineInputBorder(borderSide: BorderSide.none),
                      suffix: IconButton(
                        onPressed: () {
                          // Get_listReg002();
                        },
                        icon: Icon(
                          FontAwesomeIcons.searchengin,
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
    );
  }
}
