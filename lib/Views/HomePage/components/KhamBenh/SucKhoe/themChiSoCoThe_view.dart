import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
import 'package:fomes_mobile/Views/TemplateUI/headerBar.dart';
import 'package:get/get.dart';

class themChiSoCoThe_View extends StatelessWidget {
  const themChiSoCoThe_View({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(children: <Widget>[
      Container(
          height: Get.height * 0.58,
          width: Get.width * 0.8,
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                    color: Colors.blue,
                    //shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8.0),
                        topRight: Radius.circular(8.0))),
                child: Row(
                  children: [
                    Expanded(
                        child: headerBar(
                            lable: Text(keyLang.a_27_CHI_SO_CO_THE.tr,
                                style: CommonConsts.textStyle_01
                                    .copyWith(color: Colors.white)),
                            icon: Icon(
                              Icons.disabled_by_default,
                              color: Colors.white,
                            )))
                  ],
                ),
              ),
              Container(
                height: Get.height * 0.46,
                padding: EdgeInsets.all(0),
                decoration: BoxDecoration(
                    color: Colors.white,
                    //shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8.0),
                        bottomRight: Radius.circular(8.0))),
                child: Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        textLable_typ01(
                            lable_: keyLang.a_28_NHIET_DO.tr, witdth: 80),
                        textLable_typ01(lable_: keyLang.a_29_Spo2, witdth: 80),
                        textLable_typ01(
                            lable_: keyLang.a_30_NHIP_THO.tr, witdth: 80)
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        textLable_typ01(
                            lable_: keyLang.a_31_Mach.tr, witdth: 80),
                        textLable_typ01(
                            lable_: keyLang.a_32_Huyet_ap.tr, witdth: 160),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        textLable_typ01(
                            lable_: keyLang.a_33_Cao.tr, witdth: 80),
                        textLable_typ01(
                            lable_: keyLang.a_34_Nang.tr, witdth: 80),
                        textLable_typ01(lable_: keyLang.a_35_BMI.tr, witdth: 80)
                      ],
                    )
                  ],
                ),
              )
            ],
          )),
      Positioned(
        //button save
        top: Get.height * 0.495,
        width: 60,
        height: 40,
        left: (Get.width * 0.8) / 2 - 30,
        child: ElevatedButton(
          onPressed: () {},
          child: Icon(
            Icons.save_alt_sharp,
            color: Colors.white,
          ),
          style: ButtonStyle(
              shape: MaterialStateProperty.all(RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0)))),
        ),
      )
    ]);
  }
}
