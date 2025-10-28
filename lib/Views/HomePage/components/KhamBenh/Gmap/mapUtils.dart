import 'package:url_launcher/url_launcher.dart';

class MapUtils {
  MapUtils._();
  static Future<void> OpenMap({double? lat, double? long}) async {
    // double latt = 10.806893163509574;
    // double longttt = 106.71147144132325;
    // String url =
    //     'https://www.google.com/maps/search/?api=1&query=$latt,$longttt';
    final Uri url =
        Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$long');
    //'https://www.google.com/maps/place/455+X%C3%B4+Vi%E1%BA%BFt+Ngh%E1%BB%87+T%C4%A9nh,+Ph%C6%B0%E1%BB%9Dng+26,+B%C3%ACnh+Th%E1%BA%A1nh,+Th%C3%A0nh+ph%E1%BB%91+H%E1%BB%93+Ch%C3%AD+Minh,+Vi%E1%BB%87t+Nam/@10.8066824,106.7092291,17z/data=!3m1!4b1!4m5!3m4!1s0x317528bccdb0358d:0xe9ddebe1ad257b3c!8m2!3d10.8066824!4d106.7114178';
    try {
      // if (await canLaunch(url))
      {
        await launchUrl(url);
      }
      // else {
      //   throw 'Could not open the Map';
      // }
    } catch (e) {
      print(e);
    }
  }
}
