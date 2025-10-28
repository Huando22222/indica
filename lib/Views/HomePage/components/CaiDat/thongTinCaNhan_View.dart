import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Models/IdUser/IdUserInfo.dart';
import 'package:fomes_mobile/Models/IdUser/userInfo.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/CaiDat/viewImageAvatar_View.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/commonUI.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:mobile_number/mobile_number.dart';

class thongTinCaNhan_View extends StatelessWidget {
  thongTinCaNhan_View({Key? key}) : super(key: key);

  final double coverHeight = 120;
  final double AvatarHeight = 120;
  final TextEditingController txtHoTen = TextEditingController();
  final txtNameFind = TextEditingController();
  final chkmacdinh = false.obs;
  final formKey = GlobalKey<FormState>();

  final listLocation = [].obs;
  final selectIndex = 0.obs;
  final grpSex = 0.obs;
  final grpHonNhan = 0.obs;
  final firstvalid = false.obs;
  final imagePiker = ImagePicker();
  final infoUser ifo_User = infoUser();

  get_L002({required String name}) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);

    PhongKhamController kbCtrl = Get.find();
    listLocation.value = [];
    selectIndex.value = 0;
    var res = await kbCtrl.Get_L002(name: name);
    if (res.Succeeded) {
      listLocation.value = CommonFunts.TolowerAllkeys(res.Data as List);
    }

    CommonConsts.showdismiss();
  }

  get_L003({required String name}) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    PhongKhamController kbCtrl = Get.find();
    listLocation.value = [];
    selectIndex.value = 0;
    var res = await kbCtrl.Get_L003(id: ifo_User.provinceId.value, name: name);
    if (res.Succeeded) {
      listLocation.value = CommonFunts.TolowerAllkeys(res.Data as List);
    }
    CommonConsts.showdismiss();
  }

  get_L004({required String name}) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    PhongKhamController kbCtrl = Get.find();
    listLocation.value = [];
    selectIndex.value = 0;
    var res = await kbCtrl.Get_L004(id: ifo_User.districtId.value, name: name);
    if (res.Succeeded) {
      listLocation.value = CommonFunts.TolowerAllkeys(res.Data as List);
    }
    CommonConsts.showdismiss();
  }

  commit_IdUserInfo() async {
    IdUserInfo userInfo = IdUserInfo();
    if (ifo_User.avatarImg.value != '') {
      userInfo.Avatar = ifo_User.avatarImg.value;
    } else if (ifo_User.avatarPath.value != '') {
      Uint8List byteData = await File(ifo_User.avatarPath.value).readAsBytes();
      String imageStr = base64Encode(byteData);
      userInfo.Avatar = imageStr;
    }
    userInfo.FullName = ifo_User.txt_FullName.text;
    if (ifo_User.txt_DayOfBirth.text != "")
      userInfo.Birthday =
          CommonFunts.convertDateString(ifo_User.txt_DayOfBirth.text);
    else
      userInfo.Birthday = "";
    userInfo.Sex = ifo_User.Sex.value;
    if (ifo_User.married.value != 3) {
      userInfo.Married = ifo_User.married.value == 2 ? true : false;
    }

    userInfo.Phone = ifo_User.txt_Phone.text;
    userInfo.Email = ifo_User.txt_Email.text;
    userInfo.Address = ifo_User.txt_Address.text;
    userInfo.ProvinceId = ifo_User.provinceId.value;
    userInfo.DistId = ifo_User.districtId.value;
    userInfo.WardId = ifo_User.wardId.value;

    if (!Get.isRegistered<PhongKhamController>())
      Get.put(PhongKhamController());
    PhongKhamController pkCtrl = Get.find();
    CommonConsts.showWaitData(keyLang.a_71_Cap_nhat_du_lieu.tr);
    var res = await pkCtrl.Commit_IdUserInfo(idUserInfo: userInfo);
    if (res.Succeeded) {
      CommonConsts.showdismiss();
      messageBox.show_nackbar(
          message: keyLang.a_64_cap_nhat_thanh_cong.tr,
          iconwarning: TypeIconWarning.info);
    } else {
      CommonConsts.showdismiss();
      if (res.Message == '100') {
        messageBox.show_nackbar(
            message: 'Số điện thoại đã được dùng bởi tài khoản khác',
            duration: Duration(seconds: 3));
      } else {
        messageBox.show_nackbar(
            message: 'Cập nhật thất bại', duration: Duration(seconds: 3));
      }
    }
  }

  // Future<void> initMobileNumberState() async {
  //   if (!await MobileNumber.hasPhonePermission) {
  //     await MobileNumber.requestPhonePermission;
  //     return;
  //   }
  //   String mobileNumber = '';
  //   // Platform messages may fail, so we use a try/catch PlatformException.
  //   try {
  //     mobileNumber = (await MobileNumber.mobileNumber)!;
  //     var _simCard = (await MobileNumber.getSimCards)!;
  //     var list = _simCard
  //         .map((SimCard sim) =>
  //             'Sim Card Number: (${sim.countryPhonePrefix}) - ${sim.number}\nCarrier Name: ${sim.carrierName}\nCountry Iso: ${sim.countryIso}\nDisplay Name: ${sim.displayName}\nSim Slot Index: ${sim.slotIndex}\n\n')
  //         .toList();
  //     var x = list;
  //   } on PlatformException catch (e) {
  //     debugPrint("Failed to get mobile number because of '${e.message}'");
  //   }

  // If the widget was removed from the tree while the asynchronous platform
  // message was in flight, we want to discard the reply rather than calling
  // setState to update our non-existent appearance.
  //if (!mounted) return;

  //   var _mobileNumber = mobileNumber;
  // }
  Future<Map> getInfoFromFomes() async {
    SignIn_Controller sign = Get.find();
    if (!Get.isRegistered<PhongKhamController>())
      Get.put(PhongKhamController());
    PhongKhamController pkCtrl = Get.find();
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    if (sign.roles.contains(Roles.Doctor)) {
      var res = await pkCtrl.Get_InfoDoctorFromFomesServer();
      if (res.Succeeded) {
        CommonConsts.showdismiss();
        return CommonFunts.convertTolowerAllkeys(res.Data);
      }
    } else {
      var res = await pkCtrl.Get_InfoPatientFromFomesServer();
      if (res.Succeeded) {
        CommonConsts.showdismiss();
        return CommonFunts.convertTolowerAllkeys(res.Data);
      }
    }
    CommonConsts.showdismiss();
    return {};
  }

  get_IdUserInfo() async {
    //await initMobileNumberState();
    if (!Get.isRegistered<PhongKhamController>())
      Get.put(PhongKhamController());
    PhongKhamController pkCtrl = Get.find();
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res = await pkCtrl.Get_IdUserInfo();
    if (res.Succeeded) {
      if (res.Data != null) {
        Map info = CommonFunts.convertTolowerAllkeys(res.Data as Map);
        if (info['avatar'] != null) ifo_User.avatarImg.value = info['avatar'];
        ifo_User.txt_FullName.text = info['fullname'] ?? '';
        if (info['birthday'] != null) {
          DateTime birthday = CommonFunts.stringToDateTime(
              'yyyy-MM-ddTHH:mm:ssZ', info['birthday']);
          if (birthday.year >= 1900)
            ifo_User.txt_DayOfBirth.text = CommonFunts.toDateTime(
                info['birthday'],
                formatDate: 'dd/MM/yyyy');
        }

        ifo_User.phone.value = info['phone'] ?? '';
        ifo_User.Sex.value = info['sex'] ?? '';
        if (ifo_User.Sex.value != '') {
          grpSex.value = ifo_User.Sex.value == 'Nam' ? 1 : 2;
        }
        if (info['married'] != null) {
          ifo_User.married.value = info['married'] == true ? 2 : 1;
          grpHonNhan.value = ifo_User.married.value;
        }
        ifo_User.txt_Phone.text = info['phone'] ?? '';
        ifo_User.txt_Email.text = info['email'] ?? '';
        ifo_User.txt_Address.text = info['address'] ?? '';
        ifo_User.provinceId.value = info['provinceid'] ?? '';
        ifo_User.provinceName.value = info['provincename'] ?? '';
        ifo_User.districtId.value = info['distid'] ?? '';
        ifo_User.districtName.value = info['distname'] ?? '';
        ifo_User.wardId.value = info['wardid'] ?? '';
        ifo_User.wardName.value = info['wardname'] ?? '';
      }
    }
    CommonConsts.showdismiss();
  }

  @override
  Widget build(BuildContext context) {
    get_IdUserInfo();
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Scaffold(
          appBar: CommonConsts.appBarTemplate(title: 'Thông tin cá nhân'),
          body: ListView(children: [_wg_avatar(context), builCont(context)])),
    );
  }

  Stack topInfo(BuildContext context) {
    final double top = coverHeight - (AvatarHeight / 2);
    final double bottom = AvatarHeight / 2;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
            padding: EdgeInsets.only(bottom: bottom), child: _wg_CoverWiget()),
        Positioned(top: top, child: _wg_avatar(context)),
      ],
    );
  }

  Widget _wg_CoverWiget() {
    return Container(
      height: coverHeight,
      child: Image.network(
        'https://scontent.fsgn3-1.fna.fbcdn.net/v/t1.6435-9/68403688_2511402662255475_912484455078166528_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=e3f864&_nc_ohc=QjCcWrcJNqUAX_ACVbi&_nc_ht=scontent.fsgn3-1.fna&oh=00_AT96K12zONJRBtEQCloSIgFkwVEQG6IZXY_oxDYHnyvNgQ&oe=62F3AE7D',
        width: double.infinity,
        height: coverHeight,
      ),
    );
  }

  Widget _wg_avatar(BuildContext context) {
    return Stack(children: [
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        GestureDetector(
          onTap: () {
            // showOptionChooseImage(context);
          },
          child: CircleAvatar(
            radius: AvatarHeight / 2,
            backgroundColor: Color.fromARGB(173, 180, 174, 174),
            child: Obx(() => ClipOval(
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: SizedBox(
                    width: 115,
                    height: 115,
                    child: ifo_User.avatarImg != ''
                        ? CommonFunts.imageFromBase64String_sta(
                            ifo_User.avatarImg.value,
                            fit: BoxFit.cover)
                        : (ifo_User.avatarPath.value != ''
                            ? Image.file(
                                File(ifo_User.avatarPath.value),
                                fit: BoxFit.cover,
                              )
                            : Text('')),
                  ),
                )),
          ),
        ),
      ]),
      Positioned(
          left: (Get.width / 2) + 40,
          bottom: 0,
          child: Container(
            child: IconButton(
              onPressed: () {
                messageBox.default_YesNoAlert(
                    titleStyle: CommonConsts.TextStyle_Font01.copyWith(
                        color: CommonConsts.prkColor),
                    title: keyLang.a_53_Thong_Bao.tr,
                    Content: Text(
                        'Bạn muốn đồng bộ thông tin cá nhân với phòng khám',
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: CommonConsts.prkColor)),
                    YesClick: () async {
                      Get.back();
                      Map info = await getInfoFromFomes();
                      if (info.length > 0) {
                        if (info['avatar'] != null)
                          ifo_User.avatarImg.value = info['avatar'];
                        ifo_User.txt_FullName.text = info['fullname'] ?? '';
                        DateTime birthday = CommonFunts.stringToDateTime(
                            'yyyy-MM-ddTHH:mm:ssZ', info['birthday']);
                        if (birthday.year >= 1900)
                          ifo_User.txt_DayOfBirth.text = CommonFunts.toDateTime(
                              info['birthday'],
                              formatDate: 'dd/MM/yyyy');

                        ifo_User.phone.value = info['phone'] ?? '';
                        ifo_User.Sex.value = info['sex'] ?? '';
                        if (ifo_User.Sex.value != '') {
                          grpSex.value = ifo_User.Sex.value == 'Nam' ? 1 : 2;
                        }
                        if (info['married'] != null) {
                          ifo_User.married.value =
                              info['married'] == true ? 2 : 1;
                          grpHonNhan.value = ifo_User.married.value;
                        }

                        ifo_User.txt_Email.text = info['email'] ?? '';
                        ifo_User.txt_Address.text = info['address'] ?? '';
                        ifo_User.provinceId.value = info['provinceid'] ?? '';
                        ifo_User.provinceName.value =
                            info['provincename'] ?? '';
                        ifo_User.districtId.value = info['distid'] ?? '';
                        ifo_User.districtName.value = info['distname'] ?? '';
                        ifo_User.wardId.value = info['wardid'] ?? '';
                        ifo_User.wardName.value = info['wardname'] ?? '';
                        firstvalid.value = true;
                        var isValid = formKey.currentState!.validate();
                        if (ifo_User.Sex.value.isEmpty) {
                          return;
                        }
                        if (ifo_User.married.value == 0) {
                          return;
                        }
                        if (isValid) commit_IdUserInfo();
                      }
                    },
                    NoClick: () {
                      Get.back();
                    });
              },
              icon: Icon(
                Icons.sync,
                size: 30,
                color: Colors.green,
              ),
            ),
          ))
    ]);
  }

  builCont(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              FullName(),
              DayOfBirth(),
              Row(
                children: [
                  Sex(),
                  Married(),
                ],
              ),
              Phone(),
              Email(),
              Address(),
              Province(context),
              District(context),
              Ward(context),
              Padding(
                padding: const EdgeInsets.all(2.0),
                child: ElevatedButton(
                    onPressed: () {
                      firstvalid.value = true;
                      var isValid = formKey.currentState!.validate();
                      // if (ifo_User.Sex.value.isEmpty) {
                      //   return;
                      // }
                      // if (ifo_User.married.value == 0) {
                      //   return;
                      // }
                      if (isValid) commit_IdUserInfo();
                    },
                    child:
                        textTemplate(title: 'Cập nhật', color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _textLocation(
      {required String title,
      bool? isSelect,
      Icon? icon,
      Widget? wg_error,
      Function()? onPressed}) {
    return Container(
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: textTemplate(
                    title: title,
                    style: isSelect ?? false
                        ? CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: CommonConsts.prkColor)
                        : CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: Color.fromARGB(255, 126, 120, 120),
                            fontSize: 14,
                            fontStyle: FontStyle.italic)),
              ),
              Spacer(),
              SizedBox(
                height: 35,
                child: IconButton(
                    onPressed: onPressed,
                    icon: icon ??
                        Icon(
                          FontAwesomeIcons.locationCrosshairs,
                          color: CommonConsts.prkColor,
                        )),
              )
            ],
          ),
          Visibility(
            visible: wg_error == null ? false : true,
            child: Row(
              children: [wg_error ?? Text('')],
            ),
          )
        ],
      ),
    );
  }

  TextFormField _textfield(
      {required String hintText,
      TextEditingController? controller,
      TextInputType? keyboardType,
      String? Function(String?)? validator,
      Function(String)? onChanged,
      List<TextInputFormatter>? inputFormatters}) {
    return TextFormField(
      inputFormatters: inputFormatters,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onChanged: onChanged,
      validator: validator,
      controller: controller,
      keyboardType: keyboardType,
      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
          color: CommonConsts.prkColor, fontSize: 14),
      decoration: InputDecoration(
        errorStyle: CommonConsts.TextStyle_Font01_Regular.copyWith(
            color: Colors.red, fontSize: 11, fontStyle: FontStyle.italic),
        hintStyle: CommonConsts.TextStyle_Font01_Regular.copyWith(
            color: Color.fromARGB(255, 126, 120, 120),
            fontStyle: FontStyle.italic,
            fontSize: 14),
        hintText: hintText,
        enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
      ),
    );
  }

  Future showFindLocation(
          {required BuildContext context, required int typeLocation}) =>
      showDialog(
          context: context,
          builder: (context) => AlertDialog(
                insetPadding: const EdgeInsets.all(5),
                clipBehavior: Clip.antiAliasWithSaveLayer,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0))),
                contentPadding: EdgeInsets.zero,
                content: GestureDetector(
                  onTap: FocusScope.of(context).unfocus,
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Container(
                      color: Colors.amberAccent.withOpacity(0.2),
                      width: Get.width,
                      height: Get.height * 0.8,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 40,
                            child: Center(
                                child: textTemplate(
                                    title: typeLocation == 0
                                        ? 'Tỉnh/Thành phố'
                                        : (typeLocation == 1
                                            ? 'Quận/Huyện'
                                            : 'Phường/xã'),
                                    style:
                                        CommonConsts.TextStyle_Font01.copyWith(
                                            color: CommonConsts.prkColor,
                                            fontSize: 20))),
                          ),
                          Divider(
                            thickness: 3,
                            color: Colors.green,
                          ),
                          Expanded(
                            child: Container(
                              color: Colors.white,
                              height: Get.height * 0.58,
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      txt_Find(
                                        controller: txtNameFind,
                                        //  visiableBorder: false,
                                        hintText: typeLocation == 0
                                            ? 'Nhập tên Tỉnh/Thành phố'
                                            : (typeLocation == 1
                                                ? 'Nhập tên Quận/Huyện'
                                                : 'Nhập tên Phường/xã'),
                                        onPressed: () async {
                                          if (typeLocation == 0)
                                            get_L002(name: txtNameFind.text);
                                          else if (typeLocation == 1)
                                            get_L003(name: txtNameFind.text);
                                          else if (typeLocation == 2)
                                            get_L004(name: txtNameFind.text);
                                        },
                                      )
                                    ],
                                  ),
                                  Expanded(
                                      child: Obx(() => ListView.builder(
                                          itemCount: listLocation.length,
                                          itemBuilder: (context, index) {
                                            return Obx(() => ListTile(
                                                onTap: () {
                                                  selectIndex.value = index;
                                                },
                                                title: textTemplate(
                                                    title: listLocation[index][
                                                        typeLocation == 0
                                                            ? 'provincename'
                                                            : (typeLocation == 1
                                                                ? 'distname'
                                                                : 'wardname')],
                                                    color: selectIndex.value ==
                                                            index
                                                        ? Colors.green
                                                        : CommonConsts
                                                            .prkColor),
                                                trailing: InkWell(
                                                  onTap: () {
                                                    selectIndex.value = index;
                                                    if (listLocation.length <=
                                                        0) {
                                                      messageBox.show_nackbar(
                                                          message:
                                                              'Chưa chọn dữ liệu',
                                                          iconwarning:
                                                              TypeIconWarning
                                                                  .warning);
                                                      return;
                                                    }
                                                    if (typeLocation == 0) {
                                                      ifo_User.provinceId
                                                          .value = listLocation[
                                                              selectIndex.value]
                                                          ['provinceid'];
                                                      ifo_User.provinceName
                                                          .value = listLocation[
                                                              selectIndex.value]
                                                          ['provincename'];
                                                      ifo_User.districtId
                                                          .value = '';
                                                      ifo_User.districtName
                                                          .value = '';
                                                      ifo_User.wardId.value =
                                                          '';
                                                      ifo_User.wardName.value =
                                                          '';
                                                    } else if (typeLocation ==
                                                        1) {
                                                      ifo_User.districtId
                                                          .value = listLocation[
                                                              selectIndex.value]
                                                          ['distid'];
                                                      ifo_User.districtName
                                                          .value = listLocation[
                                                              selectIndex.value]
                                                          ['distname'];
                                                      ifo_User.wardId.value =
                                                          '';
                                                      ifo_User.wardName.value =
                                                          '';
                                                    } else if (typeLocation ==
                                                        2) {
                                                      ifo_User.wardId
                                                          .value = listLocation[
                                                              selectIndex.value]
                                                          ['wardid'];
                                                      ifo_User.wardName
                                                          .value = listLocation[
                                                              selectIndex.value]
                                                          ['wardname'];
                                                    }

                                                    Get.back();
                                                  },
                                                  child: Icon(
                                                    FontAwesomeIcons
                                                        .locationDot,
                                                    color: selectIndex.value ==
                                                            index
                                                        ? Colors.green
                                                        : CommonConsts.prkColor,
                                                  ),
                                                )));
                                          })))
                                ],
                              ),
                            ),
                          ),
                          Container(
                            color: Colors.white,
                            height: 60,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // ElevatedButton(
                                //     onPressed: () {
                                //       if (listLocation.length <= 0) {
                                //         messageBox.default_alert(
                                //             title:
                                //                 keyLang.a_53_Thong_Bao.trArgs(),
                                //             Content: textTemplate(
                                //                 title: 'Chưa chọn dữ liệu'));
                                //         return;
                                //       }
                                //       if (typeLocation == 0) {
                                //         lc.provinceid.value =
                                //             listLocation[selectIndex.value]
                                //                 ['provinceid'];
                                //         lc.provinceName.value =
                                //             listLocation[selectIndex.value]
                                //                 ['provincename'];
                                //         lc.distid.value = '';
                                //         lc.disName.value = '';
                                //         lc.wardid.value = '';
                                //         lc.wardName.value = '';
                                //       } else if (typeLocation == 1) {
                                //         lc.distid.value =
                                //             listLocation[selectIndex.value]
                                //                 ['distid'];
                                //         lc.disName.value =
                                //             listLocation[selectIndex.value]
                                //                 ['distname'];
                                //         lc.wardid.value = '';
                                //         lc.wardName.value = '';
                                //       } else if (typeLocation == 2) {
                                //         lc.wardid.value =
                                //             listLocation[selectIndex.value]
                                //                 ['wardid'];
                                //         lc.wardName.value =
                                //             listLocation[selectIndex.value]
                                //                 ['wardname'];
                                //       }

                                //       Get.back();
                                //     },
                                //     child: Text('Đồng ý')),
                                SizedBox(
                                  width: 20,
                                ),
                                ElevatedButton(
                                    onPressed: () {
                                      Get.back();
                                    },
                                    child: Text('Bỏ qua'))
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ));

  Widget FullName() {
    return Column(
      children: [
        Row(
          children: [textTemplate(title: 'Họ và tên', color: Colors.green)],
        ),
        Obx(() => Padding(
              padding: EdgeInsets.only(top: ifo_User.topVl_fullName.value),
              child: Row(
                children: [
                  SizedBox(
                      width: Get.width * 0.95,
                      height: 40,
                      child: _textfield(
                        hintText: 'Nhập họ tên...',
                        controller: ifo_User.txt_FullName,
                        validator: (value) {
                          return ifo_User.vl_FullName(value!);
                        },
                      ))
                ],
              ),
            )),
      ],
    );
  }

  Widget DayOfBirth() {
    return Column(
      children: [
        Row(
          children: [textTemplate(title: 'Ngày sinh', color: Colors.green)],
        ),
        Obx(() => Padding(
              padding: EdgeInsets.only(top: ifo_User.topVl_DayOfBirth.value),
              child: Row(
                children: [
                  SizedBox(
                    width: Get.width * 0.95,
                    height: 40,
                    child: _textfield(
                      //inputFormatters: [ifo_User.maskDayOfBirth],
                      hintText: '01/01/0001',
                      controller: ifo_User.txt_DayOfBirth,
                      keyboardType: TextInputType.name,
                      // validator: (value) {
                      //   return ifo_User.vl_DayOfBirth(value!);
                      // }
                    ),
                  )
                ],
              ),
            )),
      ],
    );
  }

  Widget Sex() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            textTemplate(title: 'Giới tính', color: Colors.green),
          ],
        ),
        Obx(() => Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 5.0),
                  child: Row(
                    children: [
                      textTemplate(title: 'Nam', color: CommonConsts.prkColor),
                      SizedBox(
                        width: 30,
                        child: Radio(
                            value: 1,
                            groupValue: grpSex.value,
                            onChanged: (val) {
                              grpSex.value = int.parse(val.toString());
                              ifo_User.Sex.value = 'Nam';
                            }),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Row(
                    children: [
                      textTemplate(title: 'Nữ', color: CommonConsts.prkColor),
                      SizedBox(
                        width: 30,
                        child: Radio(
                            value: 2,
                            groupValue: grpSex.value,
                            onChanged: (val) {
                              grpSex.value = int.parse(val.toString());
                              ifo_User.Sex.value = 'Nữ';
                            }),
                      ),
                    ],
                  ),
                ),
              ],
            )),
        // Obx(() => Visibility(
        //     visible: ifo_User.Sex.value.isEmpty && firstvalid.value,
        //     child: Row(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       children: [
        //         Text(
        //           'Chưa chọn giới tính',
        //           style: CommonConsts.TextStyle_Font01_Regular.copyWith(
        //               color: Colors.red,
        //               fontStyle: FontStyle.italic,
        //               fontSize: 11),
        //         ),
        //       ],
        //     )))
      ],
    );
  }

  Widget Married() {
    return Padding(
      padding: const EdgeInsets.only(left: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              textTemplate(title: 'Hôn nhân', color: Colors.green),
            ],
          ),
          Obx(() => Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 5.0),
                    child: Row(
                      children: [
                        textTemplate(
                            title: 'Độc thân', color: CommonConsts.prkColor),
                        SizedBox(
                          width: 25,
                          child: Radio(
                              value: 1,
                              groupValue: grpHonNhan.value,
                              onChanged: (val) {
                                grpHonNhan.value = int.parse(val.toString());
                                ifo_User.married.value = 1;
                              }),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5.0),
                    child: Row(
                      children: [
                        textTemplate(
                            title: 'Kết hôn', color: CommonConsts.prkColor),
                        SizedBox(
                          width: 25,
                          child: Radio(
                              value: 2,
                              groupValue: grpHonNhan.value,
                              onChanged: (val) {
                                grpHonNhan.value = int.parse(val.toString());
                                ifo_User.married.value = 2;
                              }),
                        ),
                      ],
                    ),
                  ),
                ],
              )),
          // Obx(() => Visibility(
          //     visible: ifo_User.married.value == 0 && firstvalid.value,
          //     child: Row(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         Text(
          //           'Chưa chọn tình trạng hôn nhân',
          //           style: CommonConsts.TextStyle_Font01_Regular.copyWith(
          //               color: Colors.red,
          //               fontStyle: FontStyle.italic,
          //               fontSize: 11),
          //         ),
          //       ],
          //     )))
        ],
      ),
    );
  }

  Widget Phone() {
    return Column(
      children: [
        Row(
          children: [textTemplate(title: 'Điện thoại', color: Colors.green)],
        ),
        Obx(() => Padding(
              padding: EdgeInsets.only(top: ifo_User.topVl_Phone.value),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0, left: 8.0),
                    child: SizedBox(
                      width: Get.width * 0.6,
                      height: 40,
                      // child: Text(
                      //   ifo_User.phone.value,
                      //   style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                      //       color: Color.fromARGB(255, 29, 133, 32),
                      //       fontSize: 14),
                      // ),
                      child: _textfield(
                        hintText: 'Nhập số điện thoại',
                        keyboardType: TextInputType.number,
                        controller: ifo_User.txt_Phone,
                        // validator: (value) {
                        //   return ifo_User.vl_Phone(value!);
                        // },
                      ),
                    ),
                  )
                ],
              ),
            ))
      ],
    );
  }

  Widget Email() {
    return Column(
      children: [
        Row(
          children: [
            textTemplate(
              title: 'Email',
              color: Colors.green,
            )
          ],
        ),
        Obx(() => Padding(
              padding: EdgeInsets.only(top: ifo_User.topVl_Email.value),
              child: Row(
                children: [
                  SizedBox(
                    width: Get.width * 0.95,
                    height: 40,
                    child: _textfield(
                      hintText: 'Nhập email',
                      keyboardType: TextInputType.emailAddress,
                      controller: ifo_User.txt_Email,
                      // validator: (value) {
                      //   return ifo_User.vl_email(value!);
                      // }
                    ),
                  )
                ],
              ),
            ))
      ],
    );
  }

  Widget Address() {
    return Column(
      children: [
        Row(
          children: [textTemplate(title: 'Địa chỉ', color: Colors.green)],
        ),
        Obx(() => Padding(
              padding: EdgeInsets.only(top: ifo_User.topVl_Adress.value),
              child: Row(
                children: [
                  SizedBox(
                    width: Get.width * 0.95,
                    height: 40,
                    child: _textfield(
                      hintText: 'Tên đường, Tòa nhà, Số nhà.',
                      controller: ifo_User.txt_Address,
                      // validator: (value) {
                      //   return ifo_User.vl_Address(value!);
                      // }
                    ),
                  )
                ],
              ),
            ))
      ],
    );
  }

  Widget Province(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            textTemplate(title: 'Tỉnh/Thành phố', color: Colors.green),
          ],
        ),
        Obx(() => _textLocation(
              title: ifo_User.provinceName.value == ''
                  ? 'Chọn Tỉnh/Thành phố'
                  : ifo_User.provinceName.value,
              isSelect: ifo_User.provinceName.value != '',
              onPressed: () async {
                get_L002(name: '');
                txtNameFind.text = '';
                await showFindLocation(context: context, typeLocation: 0);
              },
            ))
      ],
    );
  }

  Widget District(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            textTemplate(title: 'Quận/Huyện', color: Colors.green),
          ],
        ),
        Obx(() => _textLocation(
            title: ifo_User.districtName.value == ''
                ? 'Chọn Quận/Huyện'
                : ifo_User.districtName.value,
            isSelect: ifo_User.districtName.value != '',
            onPressed: () async {
              if (ifo_User.provinceId != '') {
                get_L003(name: '');
                txtNameFind.text = '';
                await showFindLocation(context: context, typeLocation: 1);
              } else {
                messageBox.show_nackbar(
                    message: 'Chọn Tỉnh/Thành phố trước',
                    iconwarning: TypeIconWarning.warning);
              }
            }))
      ],
    );
  }

  Widget Ward(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            textTemplate(title: 'Phường/Xã', color: Colors.green),
          ],
        ),
        Obx(() => _textLocation(
            title: ifo_User.wardName.value == ''
                ? 'Chọn Phường/Xã'
                : ifo_User.wardName.value,
            isSelect: ifo_User.wardName.value != '',
            onPressed: () async {
              if (ifo_User.provinceId != '') {
                get_L004(name: '');
                txtNameFind.text = '';
                await showFindLocation(context: context, typeLocation: 2);
              } else {
                // messageBox.default_alert(
                //     title: keyLang.a_53_Thong_Bao.tr,
                //     Content: textTemplate(title: 'Chọn Quận/Huyện trước'));
                messageBox.show_nackbar(
                    message: 'Chọn Quận/Huyện trước',
                    iconwarning: TypeIconWarning.warning);
              }
            }))
      ],
    );
  }

  showOptionChooseImage(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return Dialog(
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
                                    .copyWith(
                                        color: Colors.green, fontSize: 18),
                              ),
                            ],
                          )),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          onTap: () async {
                            try {
                              if (ifo_User.avatarImg.value != '') {
                                Get.back();
                                await Get.to(() => viewImageAvatar_View(),
                                    arguments: [
                                      ifo_User.avatarImg.value,
                                      ifo_User.avatarPath.value
                                    ]);
                              } else {
                                messageBox.show_nackbar(
                                    message: 'Chưa có ảnh đại diện');
                              }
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
                              'Xem ảnh',
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: CommonConsts.prkColor),
                            ),
                          ]),
                        ),
                      ),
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

                              ifo_User.avatarPath.value = pickedFile!.path;
                              if (ifo_User.avatarPath.value != '')
                                ifo_User.avatarImg.value = '';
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
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: CommonConsts.prkColor),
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

                              ifo_User.avatarPath.value =
                                  pickedFileList![0].path;
                              if (ifo_User.avatarPath.value != '')
                                ifo_User.avatarImg.value = '';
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
                              style: CommonConsts.TextStyle_Font01_Regular
                                  .copyWith(color: CommonConsts.prkColor),
                            ),
                          ]),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }
}
