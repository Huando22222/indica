import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/keyLang.dart';
import 'package:get/get.dart';

class chiTiet_ChiSoCoThe_View extends StatelessWidget {
  const chiTiet_ChiSoCoThe_View({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.lightBlueAccent.withOpacity(1),
        appBar: AppBar(
          title: Text(keyLang.a_27_CHI_SO_CO_THE.tr.toUpperCase()),
        ),
        body: ListView(
          children: <Widget>[
            itemList(),
            itemList(),
            itemList(),
            itemList(),
            itemList(),
            itemList(),
            itemList(),
            itemList()
          ],
        ),
      ),
    );
  }
}

itemList() {
  TextStyle typeHeader =
      TextStyle(color: Colors.white, fontWeight: FontWeight.bold);
  TextStyle typelabel =
      TextStyle(fontWeight: FontWeight.bold, color: Colors.blue);
  TextStyle typeText = TextStyle(color: Colors.brown);

  return Container(
    margin: EdgeInsets.only(left: 5, right: 5, top: 20),
    height: 120,
    decoration: BoxDecoration(
      color: Colors.transparent, shape: BoxShape.rectangle,
      //  borderRadius: BorderRadius.all(Radius.circular(8))
    ),
    child: Column(
      children: [
        Container(
          height: 40,
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.only(left: 5, top: 10, bottom: 5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Text(
                      keyLang.a_43_Lan_do.tr,
                      style: typeHeader,
                    ),
                    SizedBox(
                      width: 3,
                    ),
                    Text(
                      '1',
                      style: typeHeader,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      keyLang.a_44_Ngay.tr,
                      style: typeHeader,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      '22/12/2021',
                      style: typeHeader,
                    ),
                  ],
                ),
              ),
              OutlinedButton(
                style: ButtonStyle(
                    side: MaterialStateProperty.all(
                        BorderSide(width: 1, color: Colors.transparent))),
                onPressed: () {},
                child: Icon(
                  Icons.edit,
                  color: Colors.white,
                ),
              )
            ],
          ),
          decoration: BoxDecoration(
              color: Colors.teal.shade800,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8), topRight: Radius.circular(8)),
              gradient: LinearGradient(
                  colors: [
                    Colors.blue,
                    Colors.teal.shade400,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.topRight,
                  stops: [0.1, 0.8]),
              boxShadow: [
                BoxShadow(color: Colors.teal.shade500, offset: Offset(-1, -1))
              ]),
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.only(top: 4, left: 4),
            child: Column(
              children: [
                //line 1
                Row(
                  children: [
                    Container(
                      width: (Get.width - 5) / 3,
                      child: Row(
                        children: [
                          Text(
                            keyLang.a_28_NHIET_DO.tr,
                            style: typelabel,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text(
                            '37°C',
                            style: typeText,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: (Get.width - 15) / 3,
                      child: Row(
                        children: [
                          Text(
                            keyLang.a_29_Spo2.tr,
                            style: typelabel,
                          ),
                          SizedBox(
                            width: 28,
                          ),
                          Text(
                            '98',
                            style: typeText,
                          )
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        child: Row(
                          children: [
                            Text(
                              keyLang.a_30_NHIP_THO.tr,
                              style: typelabel,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              '60',
                              style: typeText,
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                //line 2
                Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 10),
                      width: (Get.width - 5) / 3,
                      child: Row(
                        children: [
                          Text(
                            keyLang.a_31_Mach.tr,
                            style: typelabel,
                          ),
                          SizedBox(
                            width: 25,
                          ),
                          Text(
                            '70',
                            style: typeText,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: (Get.width - 15) / 3,
                      child: Row(
                        children: [
                          Text(
                            keyLang.a_32_Huyet_ap.tr,
                            style: typelabel,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text(
                            '120/90',
                            style: typeText,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                //line 3
                Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 10),
                      width: (Get.width - 5) / 3,
                      child: Row(
                        children: [
                          Text(
                            keyLang.a_33_Cao.tr,
                            style: typelabel,
                          ),
                          SizedBox(
                            width: 35,
                          ),
                          Text(
                            '160',
                            style: typeText,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: (Get.width - 15) / 3,
                      child: Row(
                        children: [
                          Text(
                            keyLang.a_34_Nang.tr,
                            style: typelabel,
                          ),
                          SizedBox(
                            width: 28,
                          ),
                          Text(
                            '53',
                            style: typeText,
                          )
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        child: Row(
                          children: [
                            Text(
                              keyLang.a_35_BMI.tr,
                              style: typelabel,
                            ),
                            SizedBox(
                              width: 33,
                            ),
                            Text(
                              '24.5',
                              style: typeText,
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
              boxShadow: [
                BoxShadow(
                    color: Colors.teal.shade800.withOpacity(0.8),
                    offset: Offset(2, 2),
                    blurRadius: 1),
              ],
            ),
          ),
        )
      ],
    ),
  );
}
