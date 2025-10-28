import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '/Consts/CommonConsts.dart';
import '/Consts/imgApp.dart';
import '/Consts/keyLang.dart';
import '/Controllers/SigIn/SignIn_Controller.dart';
import '/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import '/Utils/CommonFuntions.dart';
import '/Views/HomePage/components/KhamBenh/Gmap/gmap_view.dart';
import '/Views/HomePage/components/TrangChu/LichLamViecPhongKham/lichLamViecPhongKham_View.dart';
import '/Views/HomePage/components/TrangChu/PhongKham/viewImagePhongKham.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
// import 'package:multi_image_picker/multi_image_picker.dart';
import 'package:zefyrka/zefyrka.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class itmImage {
  int id;
  String d_imag;
  String? note;
  var show = false.obs;
  TextEditingController txtNote = TextEditingController();
  itmImage(this.id, this.d_imag, this.note) {
    if (this.note != '' && this.note != null) {
      this.show.value = true;
      this.txtNote.text = this.note ?? '';
    }
  }
}

class trangChuMain_doiTac_View extends StatefulWidget {
  trangChuMain_doiTac_View({Key? key}) : super(key: key);

  @override
  State<trangChuMain_doiTac_View> createState() => _doiTac_ViewState();
}

class _doiTac_ViewState extends State<trangChuMain_doiTac_View> {
  CommonFunts Utils = CommonFunts();
  var zefyctrl = ZefyrController().obs;
  var isLoadImage = false.obs;
  var listImage = <itmImage>[].obs;
  SignIn_Controller sign = Get.find();
  Future<String> GetIntro() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    PhongKhamController pkCtrler = Get.find();
    String json = '';
    var result = await pkCtrler.Get_Introduce();
    if (result.Succeeded) {
      if (result.Data != null)
        json = result.Data;
      else
        json = "";
    }
    CommonConsts.showdismiss();
    return json;
  }

  LoadListImage() async {
    PhongKhamController pkCtrler = Get.find();
    var res = await pkCtrler.Get_ListImage();
    if (res.Succeeded) {
      var listImg = CommonFunts.TolowerAllkeys(res.Data);
      for (var item in listImg) {
        itmImage it = itmImage(item['id'], item['d_imag'], item['note']);
        listImage.add(it);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Get.put(PhongKhamController());
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          final shouldPop = await onPressBack(context);
          return shouldPop ?? false;
        },
        child: Scaffold(
          body: Stack(
            children: [
              Container(
                width: Get.width,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(
                        bottom: 25.0, left: 50, right: 50),
                    child: Text(
                      'Trang chủ',
                      // sign.ClinicName.value,
                      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                          color: Colors.white, fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                height: 80,
                decoration: CommonConsts.decorAppbar,
              ),
              Positioned(
                  top: 50,
                  left: Get.width * 0.02,
                  width: Get.width * 0.96,
                  height: 55,
                  child: Container(
                    decoration: CommonConsts.decorHeaderMenu,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          width: 140,
                          child: buildButtonHeader(
                              icon: Icon(
                                FontAwesomeIcons.calendarDays,
                                color: Colors.green,
                              ),
                              title: 'Lịch làm việc',
                              onPressed: () {
                                Get.to(() => lichLamViecPhongKham_View());
                              }),
                        ),
                        // SizedBox(
                        //     width: 90,
                        //     child: buildButtonHeader(
                        //         icon: Icon(
                        //           FontAwesomeIcons.calendarPlus,
                        //           color: Colors.green,
                        //         ),
                        //         title: 'Đặt hẹn',
                        //         onPressed: () {
                        //           SignIn_Controller sign = Get.find();
                        //           if (sign.Username.value != '') {
                        //             Get.to(() => datLich_View());
                        //           } else {
                        //             Get.toNamed(CusRouteName.dangNhap);
                        //           }
                        //         })),
                        SizedBox(
                          width: 110,
                          child: buildButtonHeader(
                              icon: Icon(
                                FontAwesomeIcons.mapLocationDot,
                                color: Colors.green,
                              ),
                              title: keyLang.a_97_ChiDuong.tr,
                              onPressed: () {
                                Get.to(() => gmap_View());
                              }),
                        )
                      ],
                    ),
                    width: Get.width * 0.9,
                    height: 50,
                  )),
              Container(
                height: Get.height,
                padding: const EdgeInsets.only(bottom: 18, top: 120),
                child: Column(children: [
                  Expanded(
                      child: FutureBuilder(
                          future: GetIntro(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              // return Center(
                              //     child: const CircularProgressIndicator.adaptive());
                              return Text('');
                            } else if (snapshot.hasError) {
                              return Center(
                                child: Text('Error'),
                              );
                            } else {
                              if (snapshot.data != '') {
                                zefyctrl.value = ZefyrController(
                                    NotusDocument.fromJson(
                                        jsonDecode(snapshot.data.toString())));
                              }
                              return Column(children: [
                                //quil.QuillToolbar.basic(controller: _quilCtrler),
                                Expanded(
                                    child: Container(
                                        child: Obx(() => Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 10.0, right: 10),
                                              child: ZefyrEditor(
                                                controller: zefyctrl.value,
                                                readOnly: true,
                                                showCursor: false,
                                              ),
                                            ))))
                              ]);
                            }
                          })),
                  Visibility(
                    visible:
                        (sign.Username == 'demobs' || sign.Username == 'hienbs')
                            ? false
                            : true,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(child: listViewImg(Get.height * 0.25)),
                      ],
                    ),
                  )
                ]),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildButtonHeader(
      {required String title,
      required Icon icon,
      required void Function()? onPressed}) {
    return Container(
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(side: BorderSide.none),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            SizedBox(
              height: 5,
            ),
            Text(
              title,
              style: CommonConsts.textStyle_01.copyWith(
                  color: Color.fromARGB(255, 44, 145, 48), fontSize: 15),
            )
          ],
        ),
      ),
    );
  }

  // Widget thuNgo(ZefyrController zefyctrl) {
  Widget listViewImg(double height) {
    return Container(
      height: height,
      child: FutureBuilder(
        future: LoadListImage(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: const CircularProgressIndicator.adaptive());
            //return Text('');
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error'),
            );
          } else {
            return Obx(() => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: listImage.length > 0 ? listImage.length : 1,
                itemBuilder: (BuildContext context, int index) {
                  return listImage.length > 0
                      ? InkWell(
                          onDoubleTap: () async {
                            Get.to(viewImagePhongKham_view());
                            // LoadListImage();
                          },
                          child: Container(
                            child: Row(
                              children: [
                                _buildNote(index),
                                SizedBox(
                                  width: 1,
                                )
                              ],
                            ),
                          ),
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                              ElevatedButton(
                                onPressed: () async {
                                  // if (listImage.length == 0 &&
                                  //     sign.roles.contains(Roles.Admin)) {
                                  //   try {
                                  //     await getImage();
                                  //     LoadListImage();
                                  //   } catch (e) {
                                  //     //print(e);
                                  //   }
                                  // }
                                },
                                child: Image.asset(
                                  AppImage.addImage,
                                  width: 150,
                                  height: 150,
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        new BorderRadius.circular(30.0),
                                  ),
                                ),
                              )
                            ]);
                }));
          }
        },
      ),
    );
  }

  Widget itemView_listMain(double height) {
    return GestureDetector(
      onTap: () {
        // Get.to(() => addListImage());
      },
      child: Image.asset(
        AppImage.no_avatar,
        width: 100,
        height: height,
      ),
    );
  }

// class addListImage extends StatelessWidget {
  Widget itemView_ListAddImage(Size size) {
    return Container(
      color: Colors.green.shade100,
      margin: EdgeInsets.only(bottom: 10),
      height: size.height,
      width: size.width,
      child: Image.asset(
        AppImage.logoFomes,
        height: size.height,
        width: size.width,
      ),
    );
  }

  Stack _buildNote(int index) {
    return Stack(
      children: [
        SizedBox(
            width: Get.width,
            child: Utils.imageFromBase64String(listImage[index].d_imag,
                fit: BoxFit.fill)),
        Visibility(
          visible: listImage[index].show.value,
          child: Positioned(
              width: Get.width - 20,
              left: 10,
              bottom: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Container(
                      height: 55,
                      decoration: BoxDecoration(
                          color: Color.fromARGB(255, 182, 199, 230)
                              .withOpacity(0.3),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      child: Container(
                        child: Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: Text(
                            listImage[index].note ?? '',
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: Color.fromARGB(255, 248, 51, 36),
                                    fontSize: 13),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 3,
                            softWrap: true,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )),
        )
      ],
    );
  }

  Future<List<ByteData>> getImage() async {
    CommonConsts.showWaitData('Lưu ảnh');
    // PhongKhamController pkCtrler = Get.find();
    //List<Asset> lstRes = [];
    List<ByteData> lstImage = [];
    try {
      // lstRes =
      //     await MultiImagePicker.pickImages(maxImages: 20, enableCamera: true);
      // int max_width = 500;
      // int height = 0;
      // // List<Map<dynamic, dynamic>> lstImageByte = [];
      // for (var asset in lstRes) {
      //   height =
      //       ((500 * (asset.originalHeight ?? 1)) / (asset.originalWidth ?? 1))
      //           .round();
      //   ByteData byteImg = await asset.getThumbByteData(max_width, height);
      //   lstImage.add(byteImg);
      //   await pkCtrler.Insert_ImageClinic(
      //       base64Encode(byteImg.buffer.asUint8List()));
      //   // lstImageByte
      //   //     .add({"d_IMAG": base64Encode(byteImg.buffer.asUint8List())});
      // }
      // // await pkCtrler.Insert_MultiImageClinic(lstImageByte);
      // EasyLoading.dismiss(animation: true);
    } catch (e) {
      print(e);
    }
    EasyLoading.dismiss(animation: true);
    return lstImage;
  }

  onPressBack(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0))),
                content: Container(
                  height: 80,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Text(keyLang.a_53_Thong_Bao.tr,
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  fontSize: 16, color: CommonConsts.prkColor)),
                        ),
                      ),
                      Divider(
                        color: Colors.grey,
                        height: 4.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Center(
                          child: Text(keyLang.a_70_Ban_muon_thoat_ung_dung.tr,
                              style: CommonConsts.TextStyle_Font01.copyWith(
                                  fontSize: 16, color: Colors.blue)),
                        ),
                      )
                    ],
                  ),
                ),
                actions: <Widget>[
                  TextButton(
                      onPressed: () {
                        //Get.offAll(trangChuMain_View());
                        // Navigator.pop(context, true);
                        if (Platform.isIOS) {
                          exit(0);
                        } else {
                          SystemNavigator.pop();
                        }
                      },
                      child: Text(
                        keyLang.a_98_DongY.tr,
                        style: CommonConsts.TextStyle_Font01.copyWith(
                            fontSize: 16),
                      )),
                  TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text(keyLang.a_99_BoQua.tr,
                          style: CommonConsts.TextStyle_Font01.copyWith(
                              fontSize: 16))),
                ]));
  }
}
