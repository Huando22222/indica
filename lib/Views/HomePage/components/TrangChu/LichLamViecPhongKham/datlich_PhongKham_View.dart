import 'package:flutter/material.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/headerBar.dart';

Widget datlich_PhongKham_View({required double height, required double width}) {
  return LayoutBuilder(builder: (context, contrains) {
    return Container(
      width: width,
      height: height,
      color: Colors.white,
      child: Column(
        children: [tieuDe(), Expanded(child: content(width, context))],
      ),
    );
  });
}

Widget tieuDe() {
  return headerBar(
      lable: text_typ01('DAT LICH KHAM 20/10/20222',
          color: Colors.white, bold: true),
      closeIconRight: true,
      colorIcon: Colors.white,
      boxDecoration:
          BoxDecoration(shape: BoxShape.rectangle, color: Colors.blue));
}

Widget content(double width, BuildContext context) {
  return Container(
    width: width,
    margin: EdgeInsets.all(5),
    child: Stack(
      children: [
        SingleChildScrollView(
          child: Column(children: [
            Row(
              children: [
                Expanded(
                  child: textLable_typ01(
                    lable_: 'Gio dat',
                    witdth: width * 0.5,
                    multiline: false,
                  ),
                ),
                InkWell(
                  onTap: () {
                    showTimePicker(
                            initialEntryMode: TimePickerEntryMode.input,
                            context: context,
                            initialTime: TimeOfDay.now())
                        .then((value) {});
                  },
                  child: Icon(
                    Icons.watch_later_outlined,
                    color: Colors.blue,
                    size: 45,
                  ),
                ),
              ],
            ),
            textLable_typ01(
              lable_: 'Dien thoai',
              witdth: width * 0.8,
              multiline: false,
            ),
            textLable_typ01(
              lable_: 'Yeu cau',
              witdth: width * 0.8,
              multiline: true,
            ),
          ]),
        )
      ],
    ),
  );
}
