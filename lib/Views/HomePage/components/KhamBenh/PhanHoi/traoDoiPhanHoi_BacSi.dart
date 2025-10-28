import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Controllers/SigIn/SignIn_Controller.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/lichSuDungThuoc_BenhNhan.dart';
import 'package:fomes_mobile/Views/TemplateUI/messageBox.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class traoDoiPhanHoi_BacSi_View extends StatelessWidget {
  traoDoiPhanHoi_BacSi_View({Key? key}) : super(key: key);
  var itemFeedBack;
  final ScrollController _scrollController = ScrollController();
  final ClassLichSuToaThuoc = lichSuDungThuoc_BenhNhan();
  final PhongKhamController pkCtrler = Get.find();
  final khamBenhController kbCtrler = Get.find();
  final showNoiDungPhanHoi = true.obs;
  final lstFeedback = [].obs;
  SignIn_Controller sigCtrl = Get.find();
  final FocusNode focusNoidung = FocusNode();
  final txtNoiDungChat = TextEditingController();
  final listAvartar = <Map>[].obs;
  DateTime tBegin = DateTime.now();
  Future<List<dynamic>> get_Med002(String mepid) async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);

    var res = await kbCtrler.Get_ListMED002ByMEPID_ForView(mepid: mepid);
    if (res.Succeeded) {
      CommonConsts.showdismiss();
      var listRes = CommonFunts.TolowerAllkeys(res.Data as List);
      return listRes;
    }
    CommonConsts.showdismiss();
    return [];
  }

  Future<bool> Insert_FeedBackTopic() async {
    if (txtNoiDungChat.text == '') {
      messageBox.show_nackbar(message: 'Nội dung không được rỗng');
      return false;
    }

    String _tBegin = CommonFunts.toDateTime(tBegin, formatDate: 'HH:mm:ss');
    String _tEnd =
        CommonFunts.toDateTime(DateTime.now(), formatDate: 'HH:mm:ss');
    List<Map> att = [];

    var res = await pkCtrler.Insert_Conversation(
        topicTitle: null,
        r_tkcid: itemFeedBack['tkcid'],
        tbegin: _tBegin,
        tend: _tEnd,
        content: txtNoiDungChat.text,
        empid: sigCtrl.EMPID.value,
        attacth: att);
    if (res.Succeeded) {
      txtNoiDungChat.text = "";

      GetFeedback();
      return true;
    } else {
      messageBox.show_nackbar(message: 'Cập nhật thất bại');
      return false;
    }
  }

  GetFeedback() async {
    CommonConsts.showWaitData(keyLang.a_68_Dang_tai_du_lieu.tr);
    var res =
        await pkCtrler.Get_FeedbackForDoctor(r_tkcid: itemFeedBack['tkcid']);
    if (res.Succeeded) {
      FocusManager.instance.primaryFocus!.unfocus();
      CommonConsts.showdismiss();
      lstFeedback.value = CommonFunts.TolowerAllkeys(res.Data);
      await Future.delayed(const Duration(milliseconds: 100));
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _scrollController.animateTo(_scrollController.position.maxScrollExtent,
            duration: Duration(milliseconds: 500), curve: Curves.fastOutSlowIn);
      });
      for (var item in lstFeedback) {
        dynamic tmp;
        if (!listAvartar
            .where((element) => element.containsKey(item['decuser']))
            .isEmpty)
          tmp = listAvartar
              .firstWhere((element) => element.containsKey(item['decuser']));
        if (tmp == null) tmp = Map();
        if (tmp.length == 0) {
          var resIfo = await pkCtrler.Get_UserInfo(userName: item['decuser']);
          if (resIfo.Succeeded) {
            if (resIfo.Data != null) {
              Map info = CommonFunts.convertTolowerAllkeys(resIfo.Data as Map);
              if (info['avatar'] != null) {
                Map<String, dynamic> it = {
                  item['decuser']: info['avatar'],
                };
                listAvartar.add(it);
              }
            }
          }
        }

        if (item['attach'] != null) {
          var itemtmp = [].obs;
          for (var it in item['attach']) {
            it = CommonFunts.convertTolowerAllkeys(it);
            itemtmp.add(it);
          }
          (item as Map).remove('attach');
          Map<String, dynamic> newMap = {'attach': itemtmp};
          item.addAll(newMap);
        }
      }
      CommonConsts.showdismiss();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (Get.arguments != null) itemFeedBack = Get.arguments;
    _scrollController.addListener(
      () {
        if (_scrollController.position.maxScrollExtent ==
            _scrollController.offset) {
          print('hết');
        } else {
          print('còn'); //thêm button floating vào để di chuyển xuống bottom
        }
      },
    );
    focusNoidung.addListener(
      () async {
        await Future.delayed(const Duration(milliseconds: 100));
        SchedulerBinding.instance.addPostFrameCallback((_) {
          _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: Duration(milliseconds: 500),
              curve: Curves.fastOutSlowIn);
        });
      },
    );
    GetFeedback();
    return SafeArea(
        child: GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Scaffold(
        appBar: CommonConsts.appBarTemplate(title: 'Nội dung phản hồi'),
        backgroundColor: Colors.green.withOpacity(0.3),
        body: SingleChildScrollView(
          child: Container(
            height: Get.height * 0.9,
            child: Column(
              children: [
                Obx(() => Visibility(
                    visible: showNoiDungPhanHoi.value, child: wg_MucPhanHoi())),
                Container(
                  margin: EdgeInsets.only(top: 10),
                  child: SizedBox(
                    height: 30,
                    child: OutlinedButton(
                        style: CommonConsts.buttonOutlineStyle,
                        onPressed: () {
                          showNoiDungPhanHoi.value = !showNoiDungPhanHoi.value;
                        },
                        child: Obx(() => Text(
                              !showNoiDungPhanHoi.value
                                  ? 'Hiển thị câu hỏi'
                                  : 'Ẩn câu hỏi',
                              style: CommonConsts.TextStyle_Font01,
                            ))),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: Get.height * 0.8,
                    child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Obx(() => ListView.builder(
                            controller: _scrollController,
                            itemCount: lstFeedback.length,
                            itemBuilder: (context, index) {
                              bool showAvatar = true;
                              if (index > 0) {
                                if (lstFeedback[index - 1]['decuser'] ==
                                    lstFeedback[index]['decuser']) {
                                  showAvatar = false;
                                }
                              }
                              if (lstFeedback[index]['decuser'] ==
                                  sigCtrl.Username.value)
                                return wg_Chat(
                                    true, lstFeedback[index], showAvatar);
                              else
                                return wg_Chat(
                                    false, lstFeedback[index], showAvatar);
                            }))),
                  ),
                ),
                inputPhanHoi()
              ],
            ),
          ),
        ),
      ),
    ));
  }

  Row inputPhanHoi() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            margin: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: TextField(
                controller: txtNoiDungChat,
                focusNode: focusNoidung,
                maxLines: null,
                style: CommonConsts.TextStyle_Font01_Regular,
                decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Nhập nội dung...',
                    hintStyle: TextStyle(color: Colors.grey.shade500),
                    suffix: IconButton(
                      onPressed: () {
                        Insert_FeedBackTopic();
                      },
                      icon: Icon(
                        FontAwesomeIcons.paperPlane,
                        color: CommonConsts.prkColor,
                        size: 20,
                      ),
                    )),
              ),
            ),
          ),
        ),
      ],
    );
  }

  wg_Chat(bool isMe, dynamic itPhanHoi, bool showavatar) {
    return Container(
      margin: EdgeInsets.all(3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          Visibility(
              visible: !isMe,
              child: Row(
                children: [
                  showavatar
                      ? CircleAvatar(
                          radius: 20,
                          child: Obx(() => SizedBox(
                                width: 40,
                                height: 40,
                                child: ClipOval(
                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                    child: listAvartar.length > 0
                                        ? (!listAvartar
                                                .where((element) =>
                                                    element.containsKey(
                                                        itPhanHoi['decuser']))
                                                .isEmpty
                                            ? CommonFunts
                                                .imageFromBase64String_sta(
                                                    listAvartar
                                                        .firstWhere((element) =>
                                                            element.containsKey(
                                                                itPhanHoi[
                                                                    'decuser']))[
                                                            itPhanHoi[
                                                                'decuser']]
                                                        .toString(),
                                                    fit: BoxFit.cover)
                                            : Icon(
                                                FontAwesomeIcons.user,
                                                size: 20,
                                              ))
                                        : Text('')),
                              )),
                        )
                      : Container(
                          width: 40,
                        ),
                  SizedBox(
                    width: 5,
                  )
                ],
              )),
          Column(
            crossAxisAlignment:
                isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment:
                    isMe ? MainAxisAlignment.start : MainAxisAlignment.end,
                children: [
                  Container(
                      padding: const EdgeInsets.all(10),
                      constraints: BoxConstraints(maxWidth: Get.width * 0.7),
                      decoration: BoxDecoration(
                          color: isMe ? Colors.blue.shade200 : Colors.white,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                              bottomLeft: Radius.circular(isMe ? 12 : 0),
                              bottomRight: Radius.circular(isMe ? 0 : 12))),
                      child: Text(itPhanHoi['inform_text'],
                          style: CommonConsts.TextStyle_Font01_Regular)),
                ],
              ),
              Container(
                constraints: BoxConstraints(maxWidth: Get.width * 0.7),
                child: Column(
                  children: [
                    Visibility(
                      visible: itPhanHoi['ptnname'] != null && showavatar,
                      child: Row(
                        mainAxisAlignment: isMe
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        children: [
                          Text(
                            itPhanHoi['ptnname'].toString(),
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: Color.fromARGB(255, 108, 107, 119),
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic),
                          ),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: itPhanHoi['empname'] != null && showavatar,
                      child: Row(
                        mainAxisAlignment: isMe
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        children: [
                          Text(
                            itPhanHoi['emptitle'].toString() +
                                ' ' +
                                itPhanHoi['empname'].toString(),
                            style:
                                CommonConsts.TextStyle_Font01_Regular.copyWith(
                                    color: Color.fromARGB(255, 108, 107, 119),
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: isMe
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        Text(
                          CommonFunts.toDateTime(
                              itPhanHoi['created_at'].toString(),
                              formatDate: 'HH:mm dd/MM/yyyy'),
                          style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                              color: Color.fromARGB(255, 119, 107, 107),
                              fontSize: 12,
                              fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
          Visibility(
            visible: isMe,
            child: Row(
              children: [
                SizedBox(
                  width: 5,
                ),
                showavatar
                    ? CircleAvatar(
                        radius: 20,
                        child: Obx(() => Visibility(
                              visible: listAvartar.length > 0,
                              child: SizedBox(
                                width: 40,
                                height: 40,
                                child: ClipOval(
                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                    child: listAvartar.length > 0
                                        ? (!listAvartar
                                                .where((element) =>
                                                    element.containsKey(
                                                        itPhanHoi['decuser']))
                                                .isEmpty
                                            ? CommonFunts.imageFromBase64String_sta(
                                                listAvartar
                                                    .firstWhere((element) =>
                                                        element.containsKey(
                                                            itPhanHoi['decuser']))[
                                                        itPhanHoi['decuser']]
                                                    .toString(),
                                                fit: BoxFit.cover)
                                            : Icon(FontAwesomeIcons.user))
                                        : Text('')),
                              ),
                            )),
                      )
                    : Container(
                        width: 40,
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget wg_MucPhanHoi() {
    return Container(
      margin: const EdgeInsets.all(5),
      decoration: CommonConsts.decorItemList(),
      padding: const EdgeInsets.only(left: 10),
      height: itemFeedBack['attach'].length > 0
          ? Get.height * 0.32
          : Get.height * 0.15,
      child: Column(
        children: [
          Row(
            children: [
              Text(
                itemFeedBack['topic_titile'],
                style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                    color: Colors.brown, fontSize: 16),
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(
                height: Get.height * 0.08,
                width: Get.width * 0.92,
                child: InkWell(
                  onDoubleTap: () {
                    Get.dialog(Dialog(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Column(
                            children: [
                              TextField(
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(color: CommonConsts.prkColor),
                                readOnly: true,
                                decoration: CommonConsts.textDecor,
                                maxLines: null,
                                controller: TextEditingController(
                                    text:
                                        itemFeedBack['inform_text'].toString()),
                              ),
                              TextButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  child: Text(
                                    'Đóng lại',
                                    style: CommonConsts.TextStyle_Font01_Regular
                                        .copyWith(color: CommonConsts.prkColor),
                                  ))
                            ],
                          ),
                        ),
                      ),
                    ));
                  },
                  child: Text(itemFeedBack['inform_text'],
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
                      style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                          color: CommonConsts.prkColor, fontSize: 16)),
                ),
              ),
            ],
          ),
          Spacer(),
          if (itemFeedBack['attach'].length > 0) itemListAttach(),
          Visibility(
            visible: itemFeedBack['ptnname'] != null,
            child: Row(
              children: [
                Text(
                  'Người tạo: ' + itemFeedBack['ptnname'],
                  style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                      color: CommonConsts.prkColor,
                      fontStyle: FontStyle.italic),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Column itemListAttach() {
    return Column(
      children: [
        Row(
          children: [
            Text(
              'Đính kèm:',
              style: CommonConsts.TextStyle_Font01.copyWith(
                  color: CommonConsts.prkColor),
            ),
          ],
        ),
        Container(
          width: Get.width,
          height: Get.height * 0.12,
          child: Obx(() => Padding(
                padding: const EdgeInsets.all(3.0),
                child: Container(
                  decoration: CommonConsts.decorBoxBorder,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: (itemFeedBack['attach'] as List).length,
                    itemBuilder: (context, itIndex) {
                      var it = (itemFeedBack['attach'] as List)[itIndex];

                      return it['att_type'] == 0
                          ? _itemViewDonThuoc(it)
                          : _itemViewImage(it);
                    },
                  ),
                ),
              )),
        ),
      ],
    );
  }

  Container _itemViewDonThuoc(it) {
    return Container(
      width: Get.height * 0.12,
      height: Get.height * 0.12,
      child: Container(
        color: Color.fromARGB(255, 224, 224, 224).withOpacity(0.3),
        child: InkWell(
          onDoubleTap: () async {
            var listThuoc = await get_Med002(it['mepid'].toString());
            if (listThuoc.length > 0) {
              Get.dialog(Dialog(
                child: Container(
                  width: Get.width,
                  height: Get.height * 0.6,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: Column(
                        children: [
                          Container(
                              height: Get.height * 0.54,
                              child:
                                  ClassLichSuToaThuoc.showToaThuoc(listThuoc)),
                          TextButton(
                              onPressed: () {
                                Get.back();
                              },
                              child: Text(
                                'Đóng lại',
                                style: CommonConsts.TextStyle_Font01_Regular
                                    .copyWith(color: CommonConsts.prkColor),
                              ))
                        ],
                      ),
                    ),
                  ),
                ),
              ));
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Mã đơn thuốc:',
                style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                    color: Colors.brown, fontSize: 14),
              ),
              Text(it['mepid'].toString().substring(4),
                  style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                      color: CommonConsts.prkColor, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }

  InkWell _itemViewImage(it) {
    return InkWell(
      onDoubleTap: () {
        Get.dialog(Dialog(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                children: [
                  CommonFunts.imageFromBase64String_sta(
                    it['att_image'].toString(),
                  ),
                  TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        'Đóng lại',
                        style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                            color: CommonConsts.prkColor),
                      ))
                ],
              ),
            ),
          ),
        ));
      },
      child: Container(
        height: Get.height * 0.12,
        width: Get.height * 0.12,
        child: it['att_image'] != null
            ? SizedBox(
                width: Get.height * 0.12,
                height: Get.height * 0.12,
                child: CommonFunts.imageFromBase64String_sta(
                  it['att_image'].toString(),
                ),
              )
            : Text(''),
      ),
    );
  }
}
