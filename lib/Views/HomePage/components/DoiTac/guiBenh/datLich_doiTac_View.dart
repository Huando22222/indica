import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/BacSi/bacSiController.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/DatLich/findGrpService.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/DatLich/findPackage.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/DatLich/findPatient.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';

class datLich_doiTac_View extends StatelessWidget {
  datLich_doiTac_View({Key? key}) : super(key: key);

  final txtGioHen = TextEditingController();
  final txtYeuCau = TextEditingController();
  final txtTrieuChung = TextEditingController();
  final txtTenKh = TextEditingController();
  final txtDienThoai = TextEditingController();
  final NgayHen = ''.obs;
  final listDoctor = <dynamic>[].obs;
  final grpVal = 0.obs;
  final txtFindService = TextEditingController();
  final txtFindGrp = TextEditingController();
  final selectIndex = 0.obs;
  final selectDoctor = false.obs;
  final bsCltr = Get.put(bacSiContrller());
  final reverseScroll = false.obs;
  final focusNodeKH = FocusNode();
  final find_GrpService _clsfindService = find_GrpService();
  final find_Package _clsfindpackage = find_Package();
  final findPatient _clsfindPatient = findPatient();
  final haveChoosePTN = false.obs;
  GetListDoctor() async {
    if (listDoctor.length == 0) {
      CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
      var res = await bsCltr.Get_ListDoctor();
      if (res.Succeeded) {
        CommonConsts.showdismiss();
        listDoctor.value = CommonFunts.TolowerAllkeys(res.Data as List);
      } else
        CommonConsts.showdismiss();
      SignIn_Controller sign = Get.find();
      for (int i = 0; i < listDoctor.length; i++) {
        if (listDoctor[i]['empid'] == sign.EMPID.value) {
          selectIndex.value = i;
          selectDoctor.value = true;
          break;
        }
      }
      CommonConsts.showdismiss();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (listDoctor.length == 0) GetListDoctor();
    focusNodeKH.addListener(
      () {
        reverseScroll.value = true;
      },
    );
    return SafeArea(
      child: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: Scaffold(
            body: Obx(() => Scrollbar(
                  child: SingleChildScrollView(
                    reverse: reverseScroll.value,
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Container(
                      width: Get.width,
                      child: Stack(
                        children: [
                          Column(
                            children: [
                              Container(
                                width: Get.width,
                                child: Center(
                                  child: Text(
                                    'Đặt lịch khám',
                                    style:
                                        CommonConsts.TextStyle_Font01.copyWith(
                                            color: Colors.white, fontSize: 22),
                                  ),
                                ),
                                height: 50,
                                decoration: CommonConsts.decorAppbar,
                              ),
                              SizedBox(height: 5),
                              SizedBox(
                                height: 140,
                                child: Row(
                                  children: [
                                    _buildChonNgayDatHen(context),
                                  ],
                                ),
                              ),
                              Column(children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      Text('Danh sách bách sĩ',
                                          style: CommonConsts.TextStyle_Font01
                                              .copyWith(
                                            color: Color.fromARGB(
                                                255, 20, 105, 174),
                                            fontSize: 20,
                                          )),
                                    ],
                                  ),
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
                                Obx(() => listDoctor.length == 0
                                    ? Container()
                                    : Visibility(
                                        visible: selectDoctor.value,
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            children: [
                                              Text(
                                                  listDoctor[selectIndex.value]
                                                          ['emptitle'] +
                                                      ": ",
                                                  style: CommonConsts
                                                          .TextStyle_Font01
                                                      .copyWith(
                                                    color: Color.fromARGB(
                                                        255, 20, 105, 174),
                                                    fontSize: 18,
                                                  )),
                                              Text(
                                                  listDoctor[selectIndex.value]
                                                      ['empname'],
                                                  style: CommonConsts
                                                          .TextStyle_Font01
                                                      .copyWith(
                                                    color: Color.fromARGB(
                                                        255, 20, 105, 174),
                                                    fontSize: 18,
                                                  )),
                                            ],
                                          ),
                                        ),
                                      )),
                                Obx(() => listDoctor.length == 0
                                    ? Container()
                                    : Visibility(
                                        visible: selectDoctor.value,
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            children: [
                                              Text("Người khám: ",
                                                  style: CommonConsts
                                                          .TextStyle_Font01
                                                      .copyWith(
                                                    color: Color.fromARGB(
                                                        255, 20, 105, 174),
                                                    fontSize: 16,
                                                  )),
                                              Text(
                                                  listDoctor[selectIndex.value]
                                                          ['emptitle'] +
                                                      " ",
                                                  style: CommonConsts
                                                          .TextStyle_Font01
                                                      .copyWith(
                                                    color: Color.fromARGB(
                                                        255, 20, 105, 174),
                                                    fontSize: 16,
                                                  )),
                                              Text(
                                                  listDoctor[selectIndex.value]
                                                      ['empname'],
                                                  style: CommonConsts
                                                          .TextStyle_Font01
                                                      .copyWith(
                                                    color: Color.fromARGB(
                                                        255, 20, 105, 174),
                                                    fontSize: 16,
                                                  )),
                                            ],
                                          ),
                                        ),
                                      )),
                                Obx(() => SizedBox(
                                    height: (_clsfindService
                                                    .listChooseService.length +
                                                _clsfindpackage
                                                    .listChooPackage.length) ==
                                            0
                                        ? 50
                                        : (_clsfindService.listChooseService.length * 28 +
                                                (_clsfindService
                                                            .listChooseService
                                                            .length ==
                                                        1
                                                    ? 45
                                                    : 30)) +
                                            (_clsfindpackage.listChooPackage
                                                        .length *
                                                    28 +
                                                (_clsfindpackage.listChooPackage
                                                            .length ==
                                                        1
                                                    ? 45
                                                    : 45)),
                                    child: _buildChonDichVu_GoiKham(context))),
                                Row(children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: textLable_typ01(
                                      lable_: 'Họ và tên khách hàng',
                                      witdth: Get.width * 0.85,
                                      multiline: false,
                                      height: 35,
                                      controller: txtTenKh,
                                      focusNode: focusNodeKH,
                                    ),
                                  ),
                                  Expanded(
                                      child: Obx(() => IconButton(
                                          onPressed: () async {
                                            if (_clsfindPatient
                                                        .ptnChoose.length ==
                                                    0 &&
                                                _clsfindPatient.InfoUser_Hir ==
                                                    null) {
                                              _clsfindPatient.InfoUser_Hir =
                                                  null;
                                              _clsfindPatient.ptnChoose = {};
                                              _clsfindPatient.InfoUser_Hir ==
                                                  null;
                                              await _clsfindPatient
                                                  .showFindPatient_ForHir(
                                                      context);
                                              if (_clsfindPatient
                                                      .ptnChoose.length >
                                                  0) {
                                                txtTenKh.text = _clsfindPatient
                                                    .ptnChoose['ptnname'];
                                                txtDienThoai.text =
                                                    _clsfindPatient.ptnChoose[
                                                            'ptnphone'] ??
                                                        '';
                                              }
                                            } else {
                                              _clsfindPatient.ptnChoose = {};
                                              _clsfindPatient.InfoUser_Hir =
                                                  null;
                                              haveChoosePTN.value = false;
                                              txtTenKh.text = '';
                                              txtDienThoai.text = '';
                                            }
                                            if (_clsfindPatient.InfoUser_Hir !=
                                                null) {
                                              txtTenKh.text = _clsfindPatient
                                                  .InfoUser_Hir!.FullName;
                                              txtDienThoai.text =
                                                  _clsfindPatient
                                                      .InfoUser_Hir!.Phone;
                                              ;
                                              haveChoosePTN.value = true;
                                            }
                                          },
                                          icon: Icon(
                                            !haveChoosePTN.value
                                                ? FontAwesomeIcons.searchengin
                                                : FontAwesomeIcons.circleMinus,
                                            color: CommonConsts.prkColor,
                                          ))))
                                ]),
                                textLable_typ01(
                                  lable_: 'Điện thoại',
                                  witdth: Get.width * 0.95,
                                  multiline: false,
                                  height: 35,
                                  controller: txtDienThoai,
                                  inputType: TextInputType.phone,
                                ),
                                textField_autosize(
                                    lable: 'Yêu cầu',
                                    txtController: txtYeuCau,
                                    width: Get.width * 0.95),
                                textField_autosize(
                                    lable: 'Triệu chứng',
                                    txtController: txtTrieuChung,
                                    width: Get.width * 0.95),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Container(
                                      width: Get.width * 0.3,
                                      child: ElevatedButton(
                                          onPressed: () async {
                                            if (txtTenKh.text.trim() == '') {
                                              messageBox.show_nackbar(
                                                  message:
                                                      'Tên khách hàng không được rỗng!');

                                              txtTenKh.text = '';
                                            } else if (txtDienThoai.text
                                                    .trim() ==
                                                '') {
                                              messageBox.show_nackbar(
                                                  message:
                                                      'Số điện thoại không được rỗng!');

                                              txtDienThoai.text = '';
                                            } else if (txtYeuCau.text.trim() ==
                                                '') {
                                              messageBox.show_nackbar(
                                                  message:
                                                      'Yêu cầu không được rỗng!');

                                              txtYeuCau.text = '';
                                            } else {
                                              if (!Get.isRegistered<
                                                  PhongKhamController>())
                                                Get.put(PhongKhamController());
                                              CommonConsts.showWaitData(keyLang
                                                  .a_71_Cap_nhat_du_lieu.tr);
                                              PhongKhamController pkCltr =
                                                  Get.find();
                                              List<Map> detail = [];
                                              for (var item in _clsfindService
                                                  .listChooseService) {
                                                Map it = {
                                                  "autoid": "",
                                                  "id": "",
                                                  "serid": item['serid'],
                                                  "ser_grpid":
                                                      item['ser_grpid'],
                                                  "sempackid": "",
                                                  "regid": "",
                                                  "decuser": ""
                                                };
                                                detail.add(it);
                                              }
                                              for (var item in _clsfindpackage
                                                  .listChooPackage) {
                                                Map it = {
                                                  "autoid": "",
                                                  "id": "",
                                                  "serid": '',
                                                  "ser_grpid": '',
                                                  "sempackid":
                                                      item['sempackid'],
                                                  "regid": "",
                                                  "decuser": ""
                                                };
                                                detail.add(it);
                                              }
                                              var result = await pkCltr.Insert_Sche002_ForHir(
                                                  noptn: _clsfindPatient.ptnChoose.length > 0
                                                      ? false
                                                      : true,
                                                  ptnId: _clsfindPatient.ptnChoose.length > 0
                                                      ? _clsfindPatient
                                                          .ptnChoose['ptnid']
                                                      : null,
                                                  exempid: selectDoctor == true
                                                      ? listDoctor[selectIndex.value]
                                                          ['empid']
                                                      : null,
                                                  exdepid: selectDoctor == true
                                                      ? listDoctor[selectIndex.value]
                                                          ['humdeptid']
                                                      : null,
                                                  request: txtYeuCau.text,
                                                  symptom: txtTrieuChung.text,
                                                  apmT_DATE: NgayHen == ''
                                                      ? CommonFunts.toDateTime(
                                                          DateTime.now(),
                                                          formatDate:
                                                              'yyyy-MM-dd')
                                                      : NgayHen.value,
                                                  apmT_TIME: txtGioHen.text,
                                                  ptnname: _clsfindPatient.ptnChoose.length > 0
                                                      ? null
                                                      : txtTenKh.text,
                                                  ptnphone: txtDienThoai.text,
                                                  detail: detail,
                                                  ptnimag: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.Avatar : null,
                                                  ptnsex: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.Sex : null,
                                                  ptnbod: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.Birthday : null,
                                                  ptnadd: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.Address : null,
                                                  ptnemail: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.Email : null,
                                                  ptnmarried: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.Married : null,
                                                  countryid: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.CountryId : null,
                                                  provinceid: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.ProvinceId : null,
                                                  distid: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.DistId : null,
                                                  wardid: _clsfindPatient.InfoUser_Hir != null ? _clsfindPatient.InfoUser_Hir!.WardId : null);
                                              if (result.Succeeded) {
                                                CommonConsts.showdismiss();
                                                Get.back();

                                                messageBox.show_nackbar(
                                                    message: keyLang
                                                        .a_64_cap_nhat_thanh_cong
                                                        .tr,
                                                    iconwarning:
                                                        TypeIconWarning.info);
                                              } else {
                                                CommonConsts.showdismiss();
                                                messageBox.show_nackbar(
                                                    message:
                                                        'Đặt hẹn thất bại');
                                              }
                                            }
                                          },
                                          child: Text(
                                            'Đặt hẹn',
                                            style: CommonConsts
                                                    .TextStyle_Font01_Regular
                                                .copyWith(fontSize: 16),
                                          )),
                                    ),
                                    SizedBox(
                                      width: 30,
                                    ),
                                    Container(
                                      width: Get.width * 0.3,
                                      child: ElevatedButton(
                                          onPressed: () {
                                            Get.back();
                                          },
                                          child: Text(
                                            'Bỏ qua',
                                            style: CommonConsts
                                                    .TextStyle_Font01_Regular
                                                .copyWith(fontSize: 16),
                                          )),
                                    ),
                                  ],
                                )
                              ]),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ))),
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
                  Container(
                    child: data["emppic"] == null
                        ? CircleAvatar(
                            radius: 30,
                            child: Image.asset(
                              AppImage.logoFomes,
                              width: 60,
                              height: 60,
                              fit: BoxFit.fill,
                            ),
                          )
                        : CircleAvatar(
                            radius: 30,
                            child: ClipOval(
                              child: SizedBox(
                                child: CommonFunts.imageFromBase64String_sta(
                                    data["emppic"].toString(),
                                    fit: BoxFit.fill),
                                width: 60,
                                height: 60,
                              ),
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
                          data["empqual"] ?? '',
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
                    right: 25,
                    child: Icon(
                      Icons.check_box_rounded,
                      color: Color.fromARGB(255, 26, 120, 29),
                    )),
              )),
        ],
      ),
    );
  }

  Widget _buildChonNgayDatHen(BuildContext context) {
    return Container(
      width: Get.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
              height: 35,
              decoration: CommonConsts.decorBoxBorder,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: Get.width * 0.66,
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Text(
                        'Ngày hẹn',
                        style: CommonConsts.TextStyle_Font01.copyWith(
                          color: Color.fromARGB(255, 20, 105, 174),
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    'Giờ hẹn',
                    style: CommonConsts.TextStyle_Font01.copyWith(
                      color: Color.fromARGB(255, 20, 105, 174),
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
              decoration: CommonConsts.decorBoxBorder,
              child: Row(
                children: [
                  Container(
                    width: Get.width * 0.66,
                    child: DatePicker(
                      DateTime.now(),
                      height: 80,
                      initialSelectedDate: DateTime.now(),
                      selectionColor: Color.fromARGB(255, 38, 100, 7),
                      selectedTextColor: Colors.white,
                      dateTextStyle:
                          CommonConsts.TextStyle_Font01_Regular.copyWith(
                              fontSize: 22, color: Colors.blue),
                      monthTextStyle:
                          CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: Colors.blue, fontSize: 12),
                      dayTextStyle:
                          CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: Colors.blue, fontSize: 12),
                      locale: 'vi',
                      onDateChange: (date) {
                        NgayHen.value = CommonFunts.toDateTime(date,
                            formatDate: 'yyyy-MM-dd');
                      },
                    ),
                  ),
                  Expanded(
                    child: Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.max,
                        children: [_builTimeControl(context)],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _builTimeControl(BuildContext context) {
    // var t = mapTextControler[lstData[index]["id"]]?[(isFTime == true ? 0 : 1)];
    return Stack(children: [
      Container(
        width: Get.width * 0.3,
        decoration: CommonConsts.decorIconMain(),
        child: TextFormField(
          controller: txtGioHen,
          maxLength: 5,
          readOnly: true,
          decoration: InputDecoration(
            hoverColor: Colors.amberAccent,
            hintText: "00:00",
            counter: Offstage(),
            hintStyle: CommonConsts.TextStyle_Font01.copyWith(
                color: Colors.blue, fontSize: 22),
            enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
          ),
          style: CommonConsts.TextStyle_Font01.copyWith(
              color: Colors.blue, fontSize: 22),
          validator: (value) {
            final reg = RegExp(r"^[0-9][0-9]:[0-9][0-9]$");
            print(reg.allMatches(value!).length);
            if (reg.allMatches(value).length == 0) {
              messageBox.show_nackbar(
                  message: '$value Không đúng định dạng giờ');
              return "";
            }
            return null;
          },
          onTap: () {
            showTimePicker(
                    initialEntryMode: TimePickerEntryMode.dial,
                    context: context,
                    initialTime: TimeOfDay(
                        hour: txtGioHen.text == ""
                            ? TimeOfDay.now().hour
                            : int.parse(txtGioHen.text.split(":")[0]),
                        minute: txtGioHen.text == ""
                            ? TimeOfDay.now().minute
                            : int.parse(txtGioHen.text.split(":")[1])))
                .then((value) {
              if (value != null) {
                String h = value.hour < 10 ? "0${value.hour}" : "${value.hour}";
                String m =
                    value.minute < 10 ? "0${value.minute}" : "${value.minute}";
                String time = h + ":" + m;
                txtGioHen.text = time;
              }
            });
          },
          onChanged: (value) {
            // onChangeTime(
            //     mapTextControler[lstData[index]["id"]]
            //             ?[(isFTime == true ? 0 : 1)] ??
            //         TextEditingController(),
            //     value);
          },
          //inputFormatters: [maskTimer],
          keyboardType: TextInputType.datetime,
          textAlign: TextAlign.center,
        ),
      ),
      Positioned(
          child: Icon(
        Icons.more_time,
        color: Colors.amber,
        size: 25,
      ))
    ]);
  }

  Widget _buildChonDichVu_GoiKham(BuildContext context) {
    return Column(
      children: [
        Visibility(
            visible: true,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: OutlinedButton(
                    style: CommonConsts.buttonOutlineStyle,
                    onPressed: () {
                      showFindService(context);
                      // var heigth =
                      //     ((_clsfindService.listChooseService.length * 20) +
                      //         20);
                      // // print('heigth service:$heigth');
                      // heigth =
                      //     (_clsfindpackage.listChooPackage.length * 20) + 20;

                      // print('heigth package:$heigth');
                    },
                    child: textTemplate(
                        title: 'Thêm dịch vụ', color: CommonConsts.prkColor),
                  ),
                ),
              ],
            )),
        Container(
          color: Colors.green.withOpacity(0.1),
          child: Column(
            children: [
              SizedBox(
                height: _clsfindService.listChooseService.length == 0
                    ? 0
                    : (_clsfindService.listChooseService.length * 22) + 20,
                child: Obx(() => Container(
                      child: Column(
                        children: [
                          Visibility(
                              visible:
                                  _clsfindService.listChooseService.length != 0,
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 8.0, top: 2, bottom: 2),
                                    child: Text(
                                      'Dịch vụ:',
                                      style: CommonConsts.TextStyle_Font01
                                          .copyWith(color: Colors.blue),
                                    ),
                                  ),
                                ],
                              )),
                          Expanded(
                            child: ListView.builder(
                                itemCount:
                                    _clsfindService.listChooseService.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        left: 15.0, bottom: 5),
                                    child: Container(
                                      height: 18,
                                      // decoration:
                                      //     CommonConsts.decorPanelFunctionTop(),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              var firstIt = _clsfindService
                                                  .listService
                                                  .firstWhereOrNull((it) =>
                                                      it['serid'] ==
                                                      _clsfindService
                                                              .listChooseService[
                                                          index]['serid']);
                                              if (firstIt != null)
                                                firstIt['choose'] = false.obs;
                                              _clsfindService.listChooseService
                                                  .removeAt(index);
                                            },
                                            child: Icon(
                                              Icons
                                                  .remove_circle_outline_rounded,
                                              color: Colors.red,
                                              size: 20,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Text(
                                            _clsfindService
                                                    .listChooseService[index]
                                                ['sernamevn'],
                                            style: CommonConsts.TextStyle_Font01
                                                .copyWith(color: Colors.green),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          ),
                        ],
                      ),
                    )),
              ),
              SizedBox(
                height: _clsfindpackage.listChooPackage.length == 0
                    ? 0
                    : (_clsfindpackage.listChooPackage.length * 22) + 20,
                child: Obx(() => Container(
                      child: Column(
                        children: [
                          Visibility(
                              visible:
                                  _clsfindpackage.listChooPackage.length != 0,
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 8.0, top: 2, bottom: 2),
                                    child: Text(
                                      'Gói dịch vụ:',
                                      style: CommonConsts.TextStyle_Font01
                                          .copyWith(color: Colors.blue),
                                    ),
                                  ),
                                ],
                              )),
                          Expanded(
                            child: ListView.builder(
                                itemCount:
                                    _clsfindpackage.listChooPackage.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        left: 15.0, bottom: 5),
                                    child: Container(
                                      height: 18,
                                      // decoration:
                                      //     CommonConsts.decorPanelFunctionTop(),
                                      child: Row(
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              var firstIt = _clsfindpackage
                                                  .listPackage
                                                  .firstWhereOrNull((it) =>
                                                      it['sempackid'] ==
                                                      _clsfindpackage
                                                              .listChooPackage[
                                                          index]['sempackid']);
                                              if (firstIt != null)
                                                firstIt['choose'] = false.obs;
                                              _clsfindpackage.listChooPackage
                                                  .removeAt(index);
                                            },
                                            child: Icon(
                                              Icons
                                                  .remove_circle_outline_rounded,
                                              color: Colors.red,
                                              size: 20,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Text(
                                            _clsfindpackage
                                                    .listChooPackage[index]
                                                ['sempacknamevn'],
                                            style: CommonConsts.TextStyle_Font01
                                                .copyWith(color: Colors.green),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          ),
                        ],
                      ),
                    )),
              ),
            ],
          ),
        )
      ],
    );
  }

  Future showFindService(BuildContext context) => showDialog(
      context: context,
      builder: (context) => AlertDialog(
            insetPadding: const EdgeInsets.all(5),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.0))),
            contentPadding: EdgeInsets.zero,
            content: SingleChildScrollView(
              child: Container(
                color: Color.fromARGB(255, 125, 232, 168).withOpacity(0.2),
                width: Get.width,
                height: Get.height * 0.8,
                child: Column(
                  children: [
                    SizedBox(
                      height: 40,
                      child: Center(
                          child: textTemplate(
                              title: 'Thêm dịch vụ',
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  color: CommonConsts.prkColor, fontSize: 20))),
                    ),
                    Divider(
                      thickness: 3,
                      color: Colors.green,
                    ),
                    Container(
                      color: Colors.white,
                      height: Get.height * 0.65,
                      child: Obx(() => Column(
                            children: [
                              _optionFindService(),
                              grpVal.value == 0
                                  ? Expanded(
                                      child: _buildFindService(
                                          context, txtFindService, () {}))
                                  : Expanded(
                                      child: _buildFindPackage(
                                          context, txtFindService, () {}))
                            ],
                          )),
                    ),
                    Expanded(
                      child: Container(
                        color: Colors.white,
                        height: 30,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                                onPressed: () {
                                  Get.back();
                                },
                                child: Text('Hoàn thành'))
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ));

  Widget _optionFindService() {
    return Column(
      children: [
        Obx(() => Row(
              children: [
                InkWell(
                  onTap: () {
                    grpVal.value = grpVal.value == 1 ? 0 : 0;
                  },
                  child: Row(
                    children: [
                      Radio(
                          value: 0,
                          groupValue: grpVal.value,
                          onChanged: (Value) {
                            grpVal.value = int.parse(Value.toString());
                          }),
                      textTemplate(
                          title: 'Dịch vụ', color: CommonConsts.prkColor),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    grpVal.value = grpVal.value == 0 ? 1 : 1;
                  },
                  child: Row(
                    children: [
                      Radio(
                          value: 1,
                          groupValue: grpVal.value,
                          onChanged: (Value) {
                            grpVal.value = int.parse(Value.toString());
                          }),
                      textTemplate(
                          title: 'Gói dịch vụ', color: CommonConsts.prkColor),
                    ],
                  ),
                ),
              ],
            )),
      ],
    );
  }

  Widget _buildFindService(BuildContext context,
      TextEditingController txtControler, Function findFunt) {
    return Column(children: [
      // Container(
      //   child: _buildTxtFind(controller: txtControler, title: ''),
      // ),
      Obx(() => Expanded(
          child: _clsfindService.tabIndexService.value == 0
              ? _clsfindService.findGrpService(context: context)
              : _clsfindService.findService(
                  context: context,
                  backGrp: () {
                    _clsfindService.tabIndexService.value = 0;
                  },
                )))
    ]);
  }

  Widget _buildFindPackage(BuildContext context,
      TextEditingController txtControler, Function findFunt) {
    return Column(children: [
      // _buildTxtFind(controller: txtControler, title: 'Nhập tên gói...'),
      Obx(() => Expanded(
          child: _clsfindpackage.tabIndexGrp.value == 0
              ? _clsfindpackage.findPackage(context: context)
              : _clsfindpackage.findService(
                  context,
                  _clsfindpackage
                          .listPackage[_clsfindpackage.selectIndexPackage.value]
                      ['sempackid'],
                  [],
                  () {
                    _clsfindpackage.tabIndexGrp.value = 0;
                  },
                )))
    ]);
  }
}
