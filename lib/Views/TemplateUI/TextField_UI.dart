part of 'Template_UI.dart';

//not import here must import into template_UI
class textField_typ01 extends StatelessWidget {
  final double? widthFactor_;
  final double? heightFactor_;
  final String? lable_;
  final String? hintText_;

  final Icon? icon_;

  const textField_typ01(
      {this.lable_,
      this.hintText_,
      this.widthFactor_,
      this.heightFactor_,
      this.icon_});

  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor_,
      heightFactor: heightFactor_,
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
                hintText: hintText_,
                label: lable_ != null ? Text(lable_ ?? '') : null,
                border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: BorderSide(
                        color: Colors.blueGrey,
                        width: 1,
                        style: BorderStyle.solid)),
                enabledBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: BorderSide(
                        color: Colors.lightBlue,
                        width: 1,
                        style: BorderStyle.solid)),
                hoverColor: Colors.amberAccent,
                prefixIcon: this.icon_),
            style: const TextStyle(
                color: Colors.blue, fontWeight: FontWeight.normal),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

TextField textMultiline() {
  return const TextField(
    maxLines: null,
    keyboardType: TextInputType.multiline,
  );
}

Text textTemplate(
    {required String title,
    TextStyle? style,
    Color? color,
    double? fontsize,
    TextAlign? textAlign}) {
  return Text(
    title,
    style: style ??
        CommonConsts.TextStyle_Font01_Regular.copyWith(
            color: color ?? CommonConsts.prkColor, fontSize: fontsize),
    textAlign: textAlign,
  );
}

Widget textField_autosize({
  required String lable,
  required TextEditingController txtController,
  required double width,
  int? maxline,
  TextStyle? textContStyle,
  FocusNode? focusNode,
}) {
  return Container(
    width: width,
    child: Stack(children: [
      Column(
        children: [
          Row(
            children: [
              Text(
                lable,
                style: CommonConsts.TextStyle_Font01_Regular.copyWith(
                    color: CommonConsts.prkColor),
              ),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                  width: 1.0, color: const Color.fromARGB(255, 42, 145, 230)),
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(5),
                  topRight: Radius.circular(5),
                  bottomLeft: Radius.circular(5),
                  bottomRight: Radius.circular(5)),
            ),
            child: TextField(
              focusNode: focusNode,
              controller: txtController,
              style: textContStyle ??
                  const TextStyle(
                      color: Colors.blue, fontWeight: FontWeight.normal),
              maxLines: maxline, //set multiline
              decoration: const InputDecoration(
                enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
        ],
      ),
    ]),
  );
}

class textLable_typ01 extends StatelessWidget {
  final double? widthFactor_;
  final double? heightFactor_;
  final double? height;
  final String? lable_;
  final String? hintText_;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final Icon? icon_;
  final double witdth;
  final bool? multiline;
  final TextAlign? align;
  final bool? visiableLable;
  final bool? visiableBorder;
  final TextStyle? style;
  final Widget? suffix;
  final int? maxlength;
  final bool? readOnly;
  final Function()? onTap;
  final FocusNode? focusNode;
  const textLable_typ01(
      {this.lable_,
      this.controller,
      this.hintText_,
      this.widthFactor_,
      this.heightFactor_,
      required this.witdth,
      this.height,
      this.icon_,
      this.multiline,
      this.inputType,
      this.align,
      this.visiableLable,
      this.visiableBorder,
      this.style,
      this.suffix,
      this.maxlength,
      this.onTap,
      this.focusNode,
      this.readOnly});

  Widget build(BuildContext context) {
    return Stack(children: [
      SizedBox(
        width: this.witdth,
        child: FractionallySizedBox(
          widthFactor: widthFactor_,
          heightFactor: heightFactor_,
          child: Column(
            children: [
              Visibility(
                visible: visiableLable ?? true,
                child: Padding(
                  padding: const EdgeInsets.only(left: 5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(lable_ ?? '',
                          style: const TextStyle(
                              color: Color.fromARGB(255, 20, 105, 174),
                              fontWeight: FontWeight.bold))
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Container(
                height: height,
                decoration: visiableBorder ?? false
                    ? null
                    : BoxDecoration(
                        border: Border.all(
                            width: 1.0,
                            color: const Color.fromARGB(255, 42, 145, 230)),
                        color: Colors.white,
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(5),
                            topRight: Radius.circular(5),
                            bottomLeft: Radius.circular(5),
                            bottomRight: Radius.circular(5)),
                      ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
      Positioned(
        top: 8,
        child: Container(
          height: height == null ? 0 : height! + 30,
          width: witdth,
          child: Center(
            child: SizedBox(
              width: witdth * 0.95,
              child: TextField(
                focusNode: focusNode,
                onTap: onTap,
                controller: controller,
                maxLines: (multiline ?? false) == true ? null : 1,
                maxLength: maxlength,
                readOnly: readOnly ?? false,
                decoration: InputDecoration(
                  counterText: '',
                  hintText: hintText_,
                  enabledBorder:
                      const OutlineInputBorder(borderSide: BorderSide.none),
                  focusedBorder: visiableBorder == true
                      ? null
                      : const OutlineInputBorder(borderSide: BorderSide.none),
                  suffix: suffix,
                ),
                textAlign: align ?? TextAlign.start,
                style: style ??
                    const TextStyle(
                        color: Colors.blue, fontWeight: FontWeight.normal),
                keyboardType: inputType,
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}

class textPassWord_typ01 extends StatelessWidget {
  final double? width_;
  final String? lable_;
  final String? hintText_;
  final Icon? icon_;
  const textPassWord_typ01(
      {this.lable_, this.hintText_, this.width_, this.icon_});

  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: width_ ?? 1.0,
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
                hintText: hintText_ ?? '',
                label: Text(lable_ ?? ''),
                border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: BorderSide(
                        color: Colors.blueGrey,
                        width: 1,
                        style: BorderStyle.solid)),
                enabledBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: BorderSide(
                        color: Colors.lightBlue,
                        width: 1,
                        style: BorderStyle.solid)),
                hoverColor: Colors.amberAccent,
                prefixIcon: icon_),
            obscureText: true,
            obscuringCharacter: '*',
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

Text text_typ01(String text, {TextStyle? textStyle, Color? color, bool? bold}) {
  return Text(
    text,
    style: textStyle ??
        TextStyle(
            color: color ?? Colors.black,
            fontWeight: (bold ?? false) == true ? FontWeight.bold : null),
  );
}
