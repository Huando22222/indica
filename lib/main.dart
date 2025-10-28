import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:fomes_mobile/Consts/CommonConsts.dart';
import 'package:fomes_mobile/Consts/Routes.dart';
import 'package:fomes_mobile/Consts/Routes_FomesApp.dart';
import 'package:fomes_mobile/Controllers/Patient/Patient_Controler.dart';
import 'package:fomes_mobile/Controllers/TrangChu/PhongKham/PhongKhamController.dart';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:fomes_mobile/Utils/CommonFuntions.dart';
import 'package:fomes_mobile/Views/HomePage/components/KhamBenh/khamBenhController.dart';
import 'package:fomes_mobile/lang/Translation_fs.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'Controllers/Global/Glbal_Controller.dart';
import 'Controllers/SigIn/SignIn_Controller.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'Views/HomePage/components/call_view.dart/incomming_call.dart';

void main() async {
  configLoading();

  await GetStorage.init();

  Get.put(BottomNav_Controller(), permanent: true);
  Get.put(SignIn_Controller(), permanent: true);
  Get.put(khamBenhController(), permanent: true);
  Get.put(Patient_Controler(), permanent: true);
  Get.put(PhongKhamController(), permanent: true);
  Get.put(Global_Controller(),
      tag: CommonConsts.tag_MainGlobal_Controller, permanent: true);

  Global_Controller gbl_c =
      Get.find(tag: CommonConsts.tag_MainGlobal_Controller);
  gbl_c.lang_code.value = Translation_service().getCurrentLange();
  if (CommonConsts.fomesApp) urlBase.url_Base = urlBase.url_fomesapi;
  // AwesomeNotifications().initialize('', [
  //   NotificationChannel(
  //     channelKey: 'sche_channel',
  //     channelName: 'Base Notifications',
  //     channelDescription: '',
  //     defaultColor: Colors.teal,
  //     importance: NotificationImportance.High,
  //     locked: false,
  //     channelShowBadge: true,
  //     enableVibration: true,
  //     enableLights: true,
  //     playSound: true,
  //     // soundSource: 'resource://raw/calling_note.m4a'
  //   ),
  // ]);
  WidgetsFlutterBinding.ensureInitialized();
  // await initializeService(); //chạy nền
  // FlutterNativeSplash.remove();
  await SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp],
  ); // To turn off landscape mode
  runApp(const FomesHome());
}

// Future<void> initializeService() async {
//   final service = FlutterBackgroundService();
//   await service.configure(
//     androidConfiguration: AndroidConfiguration(
//       // this will be executed when app is in foreground
//       // or background in separated isolate
//       onStart: onStart,
//       initialNotificationContent: '',
//       initialNotificationTitle: '',
//       // auto start service
//       autoStart: true,
//       isForegroundMode: true,
//     ),
//     iosConfiguration: IosConfiguration(
//       // auto start service
//       autoStart: true,

//       // this will be executed when app is in foreground in separated isolate
//       onForeground: onStart,

//       // you have to enable background fetch capability on xcode project
//       onBackground: onIosBackground,
//     ),
//   );
//   service.startService();
// }

// bool onIosBackground(ServiceInstance service) {
//   WidgetsFlutterBinding.ensureInitialized();
//   print('FLUTTER BACKGROUND FETCH');

//   return true;
// }

// Map info = {};
// void onStart(ServiceInstance service) async {
//   service.on('stopBg').listen((event) {
//     service.stopSelf();
//     print('stopBg');
//   });

//   service.on('ifo_acc').listen((event) {
//     info = JsonDecoder().convert(event!['info'].toString());
//     if (info.length > 0) {
//       print('startBg');

//       // createNotification_Sche(
//       //     title: '${Emojis.symbols_information} ',
//       //     body: 'test',
//       //     actionButton: [
//       //       NotificationActionButton(
//       //         key: 'GO_SCHE',
//       //         label: 'Xem lịch hẹn',
//       //       ),
//       //     ]);
//       //Lịch hẹn khám bệnh bệnh nhân
//       // try {
//       //   if (info['roles'][0].toString().contains(Roles.Guest)) {}
//       // } catch (e) {
//       //   print('err background 1:' + e.toString());
//       // }

//       // Timer.periodic(Duration(seconds: 10), (timer) async {
//       // createNotification_Sche(
//       //     title: '${Emojis.symbols_information} ',
//       //     body: "có người gọi",
//       //     actionButton: [
//       //       NotificationActionButton(
//       //         key: 'Go_call',
//       //         label: 'Xem lịch hẹn',
//       //       ),
//       //     ]);
//       //temp stop
//       //check call request
//       // String dicomId = info['dcomid'];
//       // httpServiceImp_background httpSv = Get.put(httpServiceImp_background());
//       // httpSv.curToken = info['token'];
//       // httpSv.infoLogin = info;
//       // httpSv.init();

//       // var result =
//       //     await httpSv.Call_Request(dicomId: dicomId, userId: info['userid']);
//       // if (result.Succeeded) {
//       //   print(result.Data);
//       //   final data = CommonFunts.convertTolowerAllkeys(result.Data);
//       //   service.invoke('call_request', {'callInfo': data});
//       //   // service.invoke('call_request', {'callInfo': null});
//       // }
//       // httpSv.dispose();
//       // timer.cancel();
//       //
//       // String dicomId = info['cdcomid'];
//       // var result = await httpSv.Get_Notifi(
//       //     dicomId: dicomId,
//       //     username: info['username'],
//       //     roles: (info['roles'] as List).contains(Roles.Doctor)
//       //         ? Roles.Doctor
//       //         : ((info['roles'] as List).contains(Roles.Guest)
//       //             ? Roles.Guest
//       //             : Roles.Admin));
//       // if (result.Succeeded) {
//       //   print(result);
//       //   var listData = CommonFunts.TolowerAllkeys(result.Data as List);
//       //   if (listData.length > 0) {
//       //     try {
//       //       result = await httpSv.Insert_Notifi02(
//       //           dicomId: dicomId,
//       //           id: listData[0]['id'].toString(),
//       //           id_recive: (info['roles'] as List).contains(Roles.Doctor)
//       //               ? info['empid']
//       //               : ((info['roles'] as List).contains(Roles.Guest)
//       //                   ? info['ptnid']
//       //                   : 'undifine'));
//       //       if (result.Succeeded) {
//       //         createNotification_Sche(
//       //             title: '${Emojis.symbols_information} ' +
//       //                 listData[0]['titile'].toString(),
//       //             body: listData[0]['message'].toString(),
//       //             actionButton: [
//       //               NotificationActionButton(
//       //                 key: 'GO_SCHE',
//       //                 label: 'Xem lịch hẹn',
//       //               ),
//       //             ]);
//       //         print('Insert Notifi2 success');
//       //       } else {
//       //         print('Insert Notifi2 fail');
//       //       }
//       //     } catch (e) {
//       //       print(e);
//       //     }
//       //   }
//       // }
//       ///end
//       // print(info);
//       // });
//     }
//   });
//   service.on('ifo_acc').listen((event) {});
// }

void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 30
    ..textColor = Color.fromARGB(255, 19, 7, 245)
    ..radius = 20
    ..backgroundColor = Color.fromARGB(255, 207, 235, 220).withOpacity(0.8)
    ..maskColor = Colors.white
    ..indicatorColor = Color.fromARGB(255, 19, 7, 245)
    ..userInteractions = false
    ..dismissOnTap = false
    ..boxShadow = <BoxShadow>[]
    ..indicatorType = EasyLoadingIndicatorType.threeBounce;
  ;
}

// StreamSubscription<ReceivedAction>? _actionStream;
// lisien() async {
//   if (_actionStream != null) await _actionStream!.cancel();
//   _actionStream = AwesomeNotifications().actionStream.listen((mes) {
//     print(mes.buttonKeyPressed);
//     if (mes.buttonKeyPressed == 'Go_call') {
//       // Get.to(() => incomming_call());
//     }
//   });
// }

class FomesHome extends StatefulWidget {
  const FomesHome({Key? key}) : super(key: key);

  @override
  State<FomesHome> createState() => _FomesHomeState();
}

class _FomesHomeState extends State<FomesHome> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    final storage = GetStorage();
    //build ứng dụng cho riêng phòng khám
    storage.write('DCOMID_main', {
      'DCOMID_main': CommonConsts.DCOMID_main,
      'DCOM_type': CommonConsts.FOMES_TYPE,
      'DCOM_name': CommonConsts.ClinicName_main
    });

    ///
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) return;
    final isBackground = state == AppLifecycleState.paused;
    if (isBackground) {
      //handle background event
    }
  }

  @override
  Widget build(BuildContext context) {
    // lisien();
    return GetMaterialApp(
      theme: ThemeData(
        primaryColor: Colors.lightBlue,
      ),
      title: 'FOMES',
      initialRoute: CommonConsts.fomesApp == false
          ? CusRouteName.mainPage
          : CusRouteName_FomesApp.mainPage,
      getPages: CommonConsts.fomesApp == false ? getPages : getPages_FomesApp,
      debugShowCheckedModeBanner: false,
      translations: Translation_service(),
      locale: Translation_service().getCurrentLocale(),
      fallbackLocale: Locale('en', 'US'),
      builder: EasyLoading.init(),
      //home: lichLamViecBacSi_View(),
    );
  }
}
