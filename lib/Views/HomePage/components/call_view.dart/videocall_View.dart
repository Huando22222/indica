// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:flutter_webrtc_wrapper/flutter_webrtc_wrapper.dart';
// import 'package:fomes_mobile/Consts/CommonConsts.dart';
// import 'package:fomes_mobile/Services/http/urlBase.dart';
// import 'package:fomes_mobile/Utils/CommonFuntions.dart';
// import 'package:fomes_mobile/Views/HomePage/components/call_view.dart/controlpanel.dart';
// import 'package:fomes_mobile/Views/HomePage/components/call_view.dart/remote_connection.dart';
// import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
// import 'package:get/get.dart';
// import 'package:flutter_webrtc/src/native/factory_impl.dart' as fac;

// class call_View extends StatefulWidget {
//   call_View({Key? key}) : super(key: key);

//   @override
//   State<call_View> createState() => _call_ViewState();
// }

// class _call_ViewState extends State<call_View> {
//   final infocall = {}.obs;
//   final String user1 = 'user1';
//   final String user2 = 'user2';
//   final _localRenderer = RTCVideoRenderer();

//   final Map<String, dynamic> mediaConstraints = <String, dynamic>{
//     "audio": true,
//     "video": false
//   };

//   bool isConnectionFailed = false;

//   WebRTCMeetingHelper? meetingHelper;

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: CommonConsts.prkColor.withOpacity(0.68),
//         body: _buiMeetingRoom(),
//         bottomNavigationBar: ControlPanel(
//           onAudioToggle: onAudioToggle,
//           onVideoToggle: onVideoToggle,
//           videoEnable: isVideoEnable(),
//           audioEnable: isaudioEnable(),
//           isConnectionFailed: isConnectionFailed,
//           onReconnect: handelReconnect,
//           onMettingEnd: onMeetingEnd,
//         ),
//       ),
//     );
//   }

//   _buiMeetingRoom() {
//     return Stack(
//       children: [
//         Positioned(
//           bottom: 10,
//           right: 0,
//           child: Visibility(
//             visible: false,
//             child: SizedBox(
//               width: 150,
//               height: 200,
//               child: RTCVideoView(_localRenderer),
//             ),
//           ),
//         ),
//         meetingHelper != null &&
//                 meetingHelper!.connections.isNotEmpty &&
//                 meetingHelper!.connections.length > 0
//             ? GridView.count(
//                 crossAxisCount: meetingHelper!.connections.length < 3 ? 1 : 2,
//                 children:
//                     List.generate(meetingHelper!.connections.length, (index) {
//                   return Padding(
//                     padding: const EdgeInsets.all(1),
//                     child: Visibility(
//                       visible: meetingHelper!.connections.length > 0,
//                       child: Column(
//                         children: [
//                           Center(
//                             child: Container(
//                               width: 160,
//                               height: 160,
//                               child: CircleAvatar(
//                                 radius: 5,
//                                 backgroundColor:
//                                     Color.fromARGB(172, 252, 246, 246),
//                                 child: ClipOval(
//                                   clipBehavior: Clip.antiAliasWithSaveLayer,
//                                   child: SizedBox(
//                                     width: 150,
//                                     height: 150,
//                                     child: infocall[user2]['emppic'] != ''
//                                         ? CommonFunts.imageFromBase64String_sta(
//                                             infocall[user2]['emppic'],
//                                             fit: BoxFit.cover)
//                                         : Text(''),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(
//                             height: 10,
//                           ),
//                           textTemplate(
//                               title: infocall[user2]['emptitle'] +
//                                   ' ' +
//                                   infocall[user2]['empname'],
//                               color: Colors.white,
//                               fontsize: 18),
//                           SizedBox(
//                             height: 5,
//                           ),
//                           textTemplate(
//                               title: 'Đang gọi',
//                               color: Colors.white,
//                               fontsize: 16)
//                         ],
//                       ),
//                       // child: RemoteConnection(
//                       //   renderer: meetingHelper!.connections[index].renderer,
//                       //   connection: meetingHelper!.connections[index],
//                       // ),
//                     ),
//                   );
//                 }),
//               )
//             : Positioned(
//                 top: 30,
//                 width: Get.width,
//                 child: Column(
//                   children: [
//                     Center(
//                       child: Container(
//                         width: 160,
//                         height: 160,
//                         child: CircleAvatar(
//                           radius: 5,
//                           backgroundColor: Color.fromARGB(172, 252, 246, 246),
//                           child: ClipOval(
//                             clipBehavior: Clip.antiAliasWithSaveLayer,
//                             child: SizedBox(
//                               width: 150,
//                               height: 150,
//                               child: infocall[user2]['emppic'] != ''
//                                   ? CommonFunts.imageFromBase64String_sta(
//                                       infocall[user2]['emppic'],
//                                       fit: BoxFit.cover)
//                                   : Text(''),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: 10,
//                     ),
//                     textTemplate(
//                         title: infocall[user2]['emptitle'] +
//                             ' ' +
//                             infocall[user2]['empname'],
//                         color: Colors.white,
//                         fontsize: 18),
//                     SizedBox(
//                       height: 5,
//                     ),
//                     textTemplate(
//                         title: 'Đang đổ chuông',
//                         color: Colors.white,
//                         fontsize: 16)
//                   ],
//                 ),
//               ),
//       ],
//     );
//   }

//   void startMeeting() async {
//     try {
//       infocall.value = Get.arguments;
//       final String userId = infocall[user1]['id'];
//       meetingHelper = WebRTCMeetingHelper(
//           url: urlBase.url_callapi,
//           meetingId: userId,
//           userId: userId,
//           name: infocall[user1]['empname']);
//       MediaStream _localStream =
//           await fac.navigator.mediaDevices.getUserMedia(mediaConstraints);
//       _localRenderer.srcObject = _localStream;
//       // _localRenderer.srcObject?.getAudioTracks()[0].enableSpeakerphone(true);
//       meetingHelper!.stream = _localStream;
//       meetingHelper!.on("open", context, (ev, context) {
//         setState(() {
//           isConnectionFailed = false;
//         });
//       });
//       meetingHelper!.on("connection", context, (ev, context) {
//         setState(() {
//           isConnectionFailed = false;
//         });
//       });
//       meetingHelper!.on("user-left", context, (ev, context) {
//         setState(() {
//           isConnectionFailed = false;
//         });
//       });
//       meetingHelper!.on("video-toggle", context, (ev, context) {
//         setState(() {});
//       });
//       meetingHelper!.on("audio-toggle", context, (ev, context) {
//         setState(() {});
//       });
//       meetingHelper!.on("meeting-ended", context, (ev, context) {
//         setState(() {
//           onMeetingEnd();
//         });
//       });
//       meetingHelper!.on("connection-setting-changed", context, (ev, context) {
//         setState(() {
//           isConnectionFailed = false;
//         });
//       });
//       meetingHelper!.on("stream-changed", context, (ev, context) {
//         setState(() {
//           isConnectionFailed = false;
//         });
//       });

//       setState(() {});
//     } catch (e) {
//       var er = e;
//     }
//   }

//   initRenderer() async {
//     await _localRenderer.initialize();
//   }

//   @override
//   void initState() {
//     super.initState();
//     initRenderer();
//     startMeeting();
//   }

//   @override
//   void deactivate() {
//     super.deactivate();
//     _localRenderer.dispose();
//     if (meetingHelper != null) {
//       meetingHelper!.destroy();
//       meetingHelper = null;
//     }
//   }

//   handelReconnect() {
//     if (meetingHelper != null) {
//       meetingHelper!.reconnect();
//     }
//   }

//   onMeetingEnd() {
//     if (meetingHelper != null) {
//       meetingHelper!.endMeeting();
//       meetingHelper == null;
//       Get.back();
//     }
//   }

//   onAudioToggle() {
//     if (meetingHelper != null) {
//       setState(() {
//         meetingHelper!.toggleAudio();
//       });
//     }
//   }

//   onVideoToggle() {
//     if (meetingHelper != null) {
//       setState(() {
//         meetingHelper!.toggleVideo();
//       });
//     }
//   }

//   bool isVideoEnable() {
//     return meetingHelper != null ? meetingHelper!.videoEnabled! : false;
//   }

//   bool isaudioEnable() {
//     return meetingHelper != null ? meetingHelper!.audioEnabled! : false;
//   }
// }
