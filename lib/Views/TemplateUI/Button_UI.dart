part of 'Template_UI.dart';

class Button_typ01 extends StatelessWidget {
  final String buttonText_;
  final double? widthFactor_;
  final Icon? icon_;

  Button_typ01({
    Key? key,
    required this.buttonText_,
    this.icon_,
    this.widthFactor_,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
        widthFactor: widthFactor_,
        child: ElevatedButton(
          onPressed: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon_ ?? Text(''),
              SizedBox(
                width: 10,
              ),
              Text(buttonText_)
            ],
          ),
        ));
  }
}

class cusButton_Funtion extends StatefulWidget {
  final String label;
  final int index;
  final active;
  final double width;
  final double height;
  final String tagIndex;
  cusButton_Funtion(
      {Key? key,
      required this.label,
      required this.index,
      required this.width,
      required this.height,
      required this.tagIndex,
      this.active})
      : super(key: key);

  @override
  State<cusButton_Funtion> createState() => _cusButton_FuntionState();
}

class _cusButton_FuntionState extends State<cusButton_Funtion> {
  @override
  Widget build(BuildContext context) {
    final shape = StadiumBorder();
    return GetBuilder<panelFuntion_Controller>(
        tag: widget.tagIndex,
        builder: (pnCtl) {
          return Container(
            decoration: ShapeDecoration(
              shape: shape,
              // gradient: LinearGradient(
              //   colors: [Colors.red, Colors.orange, Colors.indigo],
              // )
            ),
            width: widget.width,
            height: widget.height,
            child: ElevatedButton(
              onPressed: () {
                pnCtl.changeIndex(widget.index);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person,
                    size: 35,
                  ),
                  Center(
                    child: Text(
                      widget.label,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 9),
                    ),
                  )
                ],
              ),
              style: ButtonStyle(
                  backgroundColor: widget.index == pnCtl.indexButton.value
                      ? MaterialStateProperty.all(Colors.green)
                      : MaterialStateProperty.all(Colors.blue),
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)))),
            ),
          );
        });
  }
}
