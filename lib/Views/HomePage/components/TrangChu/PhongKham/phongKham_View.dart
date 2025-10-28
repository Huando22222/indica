import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/TrangChu/PhongKham/viewImagePhongKham.dart';
import 'package:get/get.dart';
// import 'package:multi_image_picker/multi_image_picker.dart';
import 'package:zefyrka/zefyrka.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class phongKham_View extends StatefulWidget {
  phongKham_View({Key? key}) : super(key: key);

  @override
  State<phongKham_View> createState() => _phongKham_ViewState();
}

class _phongKham_ViewState extends State<phongKham_View> {
  CommonFunts Utils = CommonFunts();
  var zefyctrl = ZefyrController().obs;
  var isLoadImage = false.obs;
  var listImage = [].obs;
  SignIn_Controller sign = Get.find();
  Future<String> GetIntro() async {
    PhongKhamController pkCtrler = Get.find();
    String json = '';
    var result = await pkCtrler.Get_Introduce();
    if (result.Succeeded) {
      if (result.Data != null)
        json = result.Data;
      else
        json = "";
    }
    return json;
  }

  LoadListImage() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    PhongKhamController pkCtrler = Get.find();
    var res = await pkCtrler.Get_ListImage();
    if (res.Succeeded) listImage.value = CommonFunts.TolowerAllkeys(res.Data);
    EasyLoading.dismiss(animation: false);
  }

  @override
  Widget build(BuildContext context) {
    Get.put(PhongKhamController());
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: CommonConsts.decorAppbar,
        ),
        title: Center(
            child: Text(
          keyLang.a_62_Thu_ngo.tr,
          style: CommonConsts.TextStyle_Font01.copyWith(
              color: Colors.white, fontSize: 22),
        )),
        actions: [
          Visibility(
            visible: sign.roles.contains(Roles.Guest) ? false : true,
            child: IconButton(
                icon: Icon(Icons.edit),
                onPressed: () async {
                  await Get.toNamed(CusRouteName.soanThuNgo,
                      arguments: jsonEncode(zefyctrl.value.document));
                  String contJson = await GetIntro();
                  zefyctrl.value = ZefyrController(
                      NotusDocument.fromJson(jsonDecode(contJson)));
                }),
          )
        ],
      ),
      body: Container(
        height: Get.height,
        child: Column(children: [
          Expanded(
              child: FutureBuilder(
                  future: GetIntro(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      // return Center(
                      //     child: const CircularProgressIndicator.adaptive());
                      return Text('');
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text('Error'),
                      );
                    } else {
                      if (snapshot.data != '') {
                        zefyctrl.value = ZefyrController(NotusDocument.fromJson(
                            jsonDecode(snapshot.data.toString())));
                      }
                      return Column(children: [
                        //quil.QuillToolbar.basic(controller: _quilCtrler),
                        Expanded(
                            child: Container(
                                child: Obx(() => ZefyrEditor(
                                    controller: zefyctrl.value,
                                    readOnly: true))))
                      ]);
                    }
                  })),
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(child: listViewImg(Get.height * 0.25)),
            ],
          )
        ]),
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
            // return Center(child: const CircularProgressIndicator.adaptive());
            return Text('');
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
                            await Get.to(viewImagePhongKham_view());
                            LoadListImage();
                          },
                          child: Container(
                            child: Row(
                              children: [
                                Utils.imageFromBase64String(
                                    listImage[index]["d_imag"]),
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
                                  try {
                                    await getImage();
                                    LoadListImage();
                                  } catch (e) {
                                    print(e);
                                  }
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

  Future<List<ByteData>> getImage() async {
    CommonConsts.showWaitData('Lưu ảnh');
    // PhongKhamController pkCtrler = Get.find();
    // List<Asset> lstRes = [];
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
      // await pkCtrler.Insert_MultiImageClinic(lstImageByte);
      EasyLoading.dismiss(animation: true);
    } catch (e) {
      print(e);
    }
    return lstImage;
  }
}
