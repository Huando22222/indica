import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:multi_image_picker/multi_image_picker.dart';

class itmImage {
  int id;
  String d_imag;
  String? note;
  var show = false.obs;
  TextEditingController txtNote = TextEditingController();
  var saveNote = false.obs;
  itmImage(this.id, this.d_imag, this.note) {
    if (this.note != '' && this.note != null) {
      this.show.value = true;
      this.txtNote.text = this.note ?? '';
    }
  }
}

class viewImagePhongKham_view extends StatelessWidget {
  viewImagePhongKham_view({Key? key}) : super(key: key);
  final imagePiker = ImagePicker();
  @override
  Widget build(BuildContext context) {
    CommonFunts Utils = CommonFunts();
    var itemChoose = Map<int, bool>().obs;
    var listImage = <itmImage>[].obs;
    if (Get.isRegistered<SignIn_Controller>()) Get.put(SignIn_Controller);
    SignIn_Controller sign = Get.find();
    LoadListImage() async {
      CommonConsts.showWaitData('Tải dữ liệu');
      PhongKhamController pkCtrler = Get.find();
      var res = await pkCtrler.Get_ListImage();
      if (res.Succeeded) {
        listImage.value = <itmImage>[];
        var listImg = CommonFunts.TolowerAllkeys(res.Data);
        for (var item in listImg) {
          itmImage it = itmImage(item['id'], item['d_imag'], item['note']);

          listImage.add(it);
        }
      }
      EasyLoading.dismiss();
    }

    // Future<List<ByteData>> getImage() async {
    //   PhongKhamController pkCtrler = Get.find();
    //   List<ByteData> lstImage = [];
    //   try {
    //     try {
    //       final List<XFile>? pickedFileList = await imagePiker.pickMultiImage(
    //         maxWidth: 500,
    //         // maxHeight: 100,
    //         //imageQuality: 35,
    //       );
    //       print('images:' + pickedFileList![0].length().toString());
    //       CommonConsts.showWaitData('Lưu ảnh');
    //       for (var image in pickedFileList) {
    //         var img = await image.readAsBytes();
    //         var res = await pkCtrler.Insert_ImageClinic(base64Encode(img));
    //         if (res.Succeeded) {
    //           print(res);
    //         }
    //       }
    //       LoadListImage();
    //     } catch (e) {
    //       print(e);
    //     }

    //     EasyLoading.dismiss(animation: true);
    //   } catch (e) {
    //     print(e);
    //   }
    //   return lstImage;
    // }

    showOptionChooseImage(BuildContext context) {
      PhongKhamController pkCtrler = Get.find();
      return showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(width: 1, color: Colors.white)),
              child: Container(
                height: 100,
                width: Get.width * 0.7,
                child: Center(
                  child: Container(
                    width: Get.width * 0.6,
                    child: Column(
                      children: [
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
                                CommonConsts.showWaitData('Lưu ảnh');
                                var img = await pickedFile!.readAsBytes();
                                var res = await pkCtrler.Insert_ImageClinic(
                                    base64Encode(img));
                                if (res.Succeeded) {
                                  LoadListImage();
                                  print(res);
                                  Get.back();
                                }
                                CommonConsts.showdismiss();
                              } catch (e) {
                                CommonConsts.showdismiss();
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
                                  maxWidth: 500,
                                  // maxHeight: 100,
                                  //imageQuality: 35,
                                );
                                print('images:' +
                                    pickedFileList![0].length().toString());
                                CommonConsts.showWaitData('Lưu ảnh');
                                for (var image in pickedFileList) {
                                  var img = await image.readAsBytes();
                                  var res = await pkCtrler.Insert_ImageClinic(
                                      base64Encode(img));
                                  if (res.Succeeded) {
                                    print(res);
                                  }
                                }
                                LoadListImage();
                                CommonConsts.showdismiss();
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

    return SafeArea(
        child: GestureDetector(
      onTap: () {
        //FocusScope.of(context).requestFocus(new FocusNode());
      },
      child: WillPopScope(
        onWillPop: () async {
          if (listImage.length > 0) {
            var lstSave = listImage.where(
                (it) => (it.saveNote.value == true && it.txtNote.text != ''));
            if (lstSave.length > 0) {
              messageBox.show_nackbar(message: 'Có ghi chú chưa được lưu');
              return false;
            }
          }
          return true;
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              'Ảnh phòng khám',
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: Colors.white, fontSize: 18),
            ),
            centerTitle: true,
            actions: [
              Visibility(
                  visible: sign.roles.contains(Roles.Guest)
                      ? false
                      : sign.roles.contains(Roles.Admin) &&
                              sign.isAdminPage.value
                          ? true
                          : false,
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        IconButton(
                            onPressed: () {
                              try {
                                //await getImage();
                                showOptionChooseImage(context);
                              } catch (e) {
                                print(e);
                              }
                            },
                            icon: Icon(FontAwesomeIcons.solidImages)),
                        // IconButton(
                        //     onPressed: () async {},
                        //     icon: Icon(Icons.save_alt_outlined)),
                        IconButton(
                            onPressed: () {
                              PhongKhamController pkCtrler = Get.find();
                              CommonConsts.showWaitData('Đang xóa ảnh');
                              itemChoose.forEach((key, value) async {
                                if (value == true) {
                                  await pkCtrler.Delete_ImageClinic(key);
                                  itemChoose.remove(key);
                                  listImage.removeWhere(
                                      (element) => element.id == key);
                                }
                              });
                              CommonConsts.showdismiss();
                              messageBox.show_nackbar(
                                  message: 'Xóa thành công',
                                  iconwarning: TypeIconWarning.info);
                            },
                            icon: Icon(
                              Icons.remove_circle_outline_sharp,
                              color: Colors.red,
                            ))
                      ]))
            ],
            flexibleSpace: Container(
              decoration: CommonConsts.decorAppbar,
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(10.0),
            child: FutureBuilder(
              future: LoadListImage(),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  //return Center(child: const CircularProgressIndicator.adaptive());
                  return Text('');
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Error'),
                  );
                } else {
                  return Obx(() => ListView.builder(
                        itemCount: listImage.length > 0 ? listImage.length : 0,
                        itemBuilder: (BuildContext context, int index) {
                          return listImage.length > 0
                              ? InkWell(
                                  onTap: () {
                                    FocusManager.instance.primaryFocus!
                                        .unfocus();
                                  },
                                  child: _buildItemListViewImage(
                                      Utils,
                                      listImage,
                                      index,
                                      sign,
                                      context,
                                      itemChoose))
                              : Text('');
                        },
                      ));
                }
              },
            ),
          ),
        ),
      ),
    ));
  }

  Stack _buildItemListViewImage(
      CommonFunts Utils,
      RxList<itmImage> listImage,
      int index,
      SignIn_Controller sign,
      BuildContext context,
      RxMap<int, bool> itemChoose) {
    return Stack(children: [
      Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(children: [
            Expanded(
              child: Stack(
                children: [
                  Utils.imageFromBase64String(listImage[index].d_imag),
                  Obx(() => Visibility(
                        visible: listImage[index].show.value &&
                            (sign.roles.contains(Roles.Guest)
                                ? false
                                : sign.roles.contains(Roles.Admin) &&
                                        sign.isAdminPage.value
                                    ? true
                                    : false),
                        child: Positioned(
                            bottom: 3,
                            width: Get.width - 20,
                            child: Center(
                                child: _buildNote(listImage[index].txtNote,
                                    listImage[index]))),
                      )),
                  Visibility(
                    visible: sign.roles.contains(Roles.Guest)
                        ? false
                        : sign.roles.contains(Roles.Admin) &&
                                sign.isAdminPage.value
                            ? true
                            : false,
                    child: Positioned(
                        top: 8,
                        right: 3,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: CommonConsts.decorBackgroundItemProduct(),
                        )),
                  ),
                  _OnlyViewNote(sign, listImage[index]),
                  Visibility(
                    visible: sign.roles.contains(Roles.Guest)
                        ? false
                        : sign.roles.contains(Roles.Admin) &&
                                sign.isAdminPage.value
                            ? true
                            : false,
                    child: Positioned(
                      top: 0,
                      right: -6,
                      child: _buildIconAddNote(context, listImage, index),
                    ),
                  ),
                ],
              ),
            ),
          ]),
          SizedBox(
            height: 5,
          )
        ],
      ),
      Visibility(
        visible: sign.roles.contains(Roles.Guest)
            ? false
            : sign.roles.contains(Roles.Admin) && sign.isAdminPage.value
                ? true
                : false,
        child: Positioned(
            top: 8,
            left: 8,
            child: Container(
              width: 30,
              height: 30,
              decoration: CommonConsts.decorBackgroundItemProduct(),
            )),
      ),
      Visibility(
        visible: sign.roles.contains(Roles.Guest)
            ? false
            : sign.roles.contains(Roles.Admin) && sign.isAdminPage.value
                ? true
                : false,
        child: Positioned(
          child: Obx(() => Checkbox(
                fillColor:
                    MaterialStateProperty.all(Color.fromARGB(255, 197, 57, 6)),
                onChanged: (value) {
                  if (itemChoose.length > 0) {
                    itemChoose[listImage[index].id] = value ?? false;
                  } else {
                    itemChoose[listImage[index].id] = value ?? false;
                  }
                  print(itemChoose[listImage[index].id]);
                },
                value: itemChoose[listImage[index].id] ?? false,
              )),
        ),
      )
    ]);
  }

  IconButton _buildIconAddNote(
      BuildContext context, RxList<itmImage> listImage, int index) {
    return IconButton(
        onPressed: () {
          if (listImage[index].show.value) {
            //FocusScope.of(context).requestFocus(new FocusNode());
            messageBox.default_YesNoAlert(
                title: keyLang.a_53_Thong_Bao.tr,
                Content: Text('Bạn muốn xóa ghi chú này?'),
                YesClick: () async {
                  PhongKhamController pkCtrler = Get.find();
                  var res = await pkCtrler.Update_NoteImage(
                      id: listImage[index].id, note: '');
                  if (res.Succeeded) {
                    listImage[index].saveNote.value = false;
                    listImage[index].txtNote.text = '';
                    messageBox.show_nackbar(
                        message: 'Xóa thành công',
                        iconwarning: TypeIconWarning.info);
                  }
                  listImage[index].saveNote.value = false;

                  listImage[index].show.value = !listImage[index].show.value;
                  Get.back();
                },
                NoClick: () {
                  Get.back();
                });
          } else {
            listImage[index].show.value = true;
            // FocusManager.instance.primaryFocus!.unfocus();
          }
        },
        icon: Obx(() => Icon(
              listImage[index].show.value
                  ? Icons.remove_circle
                  : Icons.add_circle,
              color: Colors.red,
            )));
  }

  Widget _buildNote(TextEditingController txtController, itmImage item) {
    return Container(
      width: Get.width - 30,
      height: 102,
      decoration: CommonConsts.decorBackgroundItemProduct(),
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ghi chú:',
              style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                  color: Colors.green),
            ),
            _buildTextField(txtController: txtController, item: item)
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
      {TextEditingController? txtController, required itmImage item}) {
    return Container(
      child: Stack(children: [
        Container(
          height: 78,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.black38, blurRadius: 1)]),
        ),
        Positioned(
          top: -10,
          child: SizedBox(
            width: Get.width - 25,
            child: Padding(
              padding: const EdgeInsets.only(right: 25),
              child: TextField(
                controller: txtController,
                maxLines: 3, //set multiline
                decoration: InputDecoration(
                  enabledBorder:
                      OutlineInputBorder(borderSide: BorderSide.none),
                  focusedBorder:
                      OutlineInputBorder(borderSide: BorderSide.none),
                ),
                onChanged: (Value) {
                  item.saveNote.value = true;
                },
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: -10,
          child: Obx(() => Visibility(
                visible: item.saveNote.value,
                child: IconButton(
                  icon: Icon(
                    Icons.save_alt_outlined,
                    color: Colors.blue,
                    size: 25,
                  ),
                  onPressed: () async {
                    PhongKhamController pkCtrler = Get.find();
                    var res = await pkCtrler.Update_NoteImage(
                        id: item.id, note: item.txtNote.text);
                    if (res.Succeeded) {
                      item.saveNote.value = false;
                      messageBox.show_nackbar(
                          message: keyLang.a_64_cap_nhat_thanh_cong.tr,
                          iconwarning: TypeIconWarning.info);
                    }
                  },
                ),
              )),
        )
      ]),
    );
  }

  Visibility _OnlyViewNote(SignIn_Controller sign, itmImage item) {
    CommonFunts Utilts = CommonFunts();
    return Visibility(
        visible: sign.roles.contains(Roles.Admin) && sign.isAdminPage.value
            ? false
            : true,
        child: Stack(
          children: [
            SizedBox(
                width: Get.width,
                child: Utilts.imageFromBase64String(item.d_imag,
                    fit: BoxFit.fill)),
            Visibility(
              visible: item.show.value,
              child: Positioned(
                  width: Get.width - 40,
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
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          child: Container(
                            child: Padding(
                              padding: const EdgeInsets.all(3.0),
                              child: Text(
                                item.note ?? '',
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(
                                        color: Color.fromARGB(255, 226, 16, 1),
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
        ));
  }
}
