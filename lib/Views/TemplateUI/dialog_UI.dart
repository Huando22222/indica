import 'package:flutter/material.dart';

class dialog_UI extends StatefulWidget {
  final child;
  dialog_UI({Key? key, required this.child}) : super(key: key);

  @override
  State<dialog_UI> createState() => _dialog_UIState();
}

class _dialog_UIState extends State<dialog_UI> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context, widget.child),
      insetAnimationDuration: Duration(seconds: 1),
    );
  }
}

dialogContent(BuildContext context, Widget child) {
  return child;
}
