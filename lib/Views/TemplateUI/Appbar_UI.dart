part of 'Template_UI.dart';

class AppBar_Typ01 extends StatelessWidget implements PreferredSizeWidget {
  const AppBar_Typ01({Key? key, this.title}) : super(key: key);
  final String? title;
  @override
  Size get preferredSize => Size.fromHeight(60.0);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title ?? ''),
      leading: Image.asset(
        AppImage.logoFomes,
        width: 100,
        height: 100,
      ),
      flexibleSpace: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [Colors.purple, Colors.deepPurple, Colors.red],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight)),
      ),
    );
  }
}
