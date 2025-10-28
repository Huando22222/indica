import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/imgApp.dart';

class Background_01 extends StatelessWidget {
  const Background_01({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Column(
      //column is a background (imgae logon + register account)
      children: <Widget>[
        Container(
          color: Colors.lightBlue,
          height: size.height * 0.4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Hero(
                  tag: 'logoFomes',
                  child: Image.asset(
                    AppImage.logoFomes,
                    width: 200,
                    height: 200,
                  )),
            ],
          ),
        ),
      ],
    );
  }
}
