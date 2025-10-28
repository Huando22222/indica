import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/placeholder.dart';

class trangMotValid_view extends StatelessWidget {
  const trangMotValid_view({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
                child: Container(
              color: Colors.blue,
            )),
          ],
        ),
      ),
    );
  }
}
