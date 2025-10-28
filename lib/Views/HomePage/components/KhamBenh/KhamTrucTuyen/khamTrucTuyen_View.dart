import 'package:flutter/material.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';

class khamTrucTuyen_View extends StatelessWidget {
  final height;
  const khamTrucTuyen_View({Key? key, required this.height}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: this.height,
      child: Center(
        child: Text(
          'Khám trực tuyến',
          style: CommonConsts.textStyle_01,
        ),
      ),
    );
  }
}
