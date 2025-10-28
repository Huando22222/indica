// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc_wrapper/webrtc_meeting_helper.dart';
// import 'package:fomes_mobile/Consts/CommonConsts.dart';
// import 'package:fomes_mobile/Consts/imgApp.dart';
// import 'package:fomes_mobile/Services/http/urlBase.dart';
// import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:get/get.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
// import 'package:flutter_webrtc/src/native/factory_impl.dart' as fac;

// class outgoing_call extends StatefulWidget {
//   outgoing_call({Key? key}) : super(key: key);

//   @override
//   State<outgoing_call> createState() => _incomming_callState();
// }

// class _incomming_callState extends State<outgoing_call> {
//   final infocall = {}.obs;

//   final String user1 = 'user1';

//   final String user2 = 'user2';

//   final _localRenderer = RTCVideoRenderer();

//   final Map<String, dynamic> mediaConstraints = <String, dynamic>{
//     "audio": true,
//     "video": false
//   };
//   // void playRingTone() {
//   //   FlutterRingtonePlayer.play(
//   //       fromAsset: AppImage.ring_tone_android, looping: true);
//   // }

//   // void stopRingTone() {
//   //   FlutterRingtonePlayer.stop();
//   // }

//   bool isConnectionFailed = false;

//   WebRTCMeetingHelper? meetingHelper;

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
//           print('rtc: open');
//         });
//       });
//       meetingHelper!.on("connection", context, (ev, context) {
//         setState(() {
//           isConnectionFailed = false;
//           print('rtc: connection');
//         });
//       });
//       meetingHelper!.on("user-left", context, (ev, context) {
//         setState(() {
//           isConnectionFailed = false;
//           print('rtc: user-left');
//         });
//       });
//       meetingHelper!.on("video-toggle", context, (ev, context) {
//         setState(() {
//           print('rtc: ideo-toggle');
//         });
//       });
//       meetingHelper!.on("audio-toggle", context, (ev, context) {
//         setState(() {
//           print('rtc:audio-toggle');
//         });
//       });
//       meetingHelper!.on("meeting-ended", context, (ev, context) {
//         setState(() {
//           onMeetingEnd();
//           print('rtc:meeting-ended');
//         });
//       });
//       meetingHelper!.on("connection-setting-changed", context, (ev, context) {
//         setState(() {
//           isConnectionFailed = false;
//           print('rtc: connection-setting-changed');
//         });
//       });
//       meetingHelper!.on("stream-changed", context, (ev, context) {
//         setState(() {
//           isConnectionFailed = false;
//           print('rtc: stream-changed');
//         });
//       });
//       setState(() {});
//     } catch (e) {
//       var er = e;
//     }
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

//   initRenderer() async {
//     await _localRenderer.initialize();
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

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: CommonConsts.prkColor.withOpacity(0.68),
//         body: Column(
//           children: [
//             Spacer(
//               flex: 1,
//             ),
//             info_usercall(),
//             Spacer(
//               flex: 3,
//             ),
//             button_call(
//               onSpeaker: () {},
//               onDeny: () {
//                 onMeetingEnd();
//               },
//               onMic: () {},
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class button_call extends StatelessWidget {
//   button_call(
//       {Key? key,
//       required this.onSpeaker,
//       required this.onDeny,
//       required this.onMic})
//       : super(key: key);
//   Function()? onSpeaker;
//   Function()? onDeny;
//   Function()? onMic;
//   @override
//   Widget build(BuildContext context) {
//     return Flexible(
//         flex: 3,
//         child: Column(
//           children: [
//             Spacer(
//               flex: 1,
//             ),
//             Flexible(
//                 flex: 2,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     Flexible(
//                       flex: 1,
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           CircleAvatar(
//                             backgroundColor: Color.fromARGB(255, 11, 72, 122)
//                                 .withOpacity(0.68),
//                             radius: 35,
//                             child: IconButton(
//                                 onPressed: onSpeaker,
//                                 // () {
//                                 //   try {
//                                 //     FlutterRingtonePlayer.stop();
//                                 //   } catch (e) {}
//                                 // },
//                                 icon: Icon(
//                                   FontAwesomeIcons.volumeHigh,
//                                   size: 30,
//                                   color: Colors.white,
//                                 )),
//                           ),
//                           SizedBox(
//                             height: 3,
//                           ),
//                           textTemplate(title: 'Loa', color: Colors.white)
//                         ],
//                       ),
//                     ),
//                     Flexible(
//                       flex: 1,
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           CircleAvatar(
//                             backgroundColor: Colors.red,
//                             radius: 35,
//                             child: IconButton(
//                                 onPressed: onDeny,
//                                 // () {
//                                 //   try {
//                                 //     FlutterRingtonePlayer.play(
//                                 //         fromAsset(: AppImage.ring_tone_android,
//                                 //         looping:) true);

//                                 //     // FlutterRingtonePlayer.play(
//                                 //     //   //android: AndroidSounds.ringtone,
//                                 //     //   fromAsset: AppImage.ring_tone_android,
//                                 //     //   //ios: IosSounds.glass,
//                                 //     //   looping: true, // Android only - API >= 28
//                                 //     //   // volume: 0.1, // Android only - API >= 28
//                                 //     //   asAlarm: false, // Android only - all APIs
//                                 //     // );
//                                 //   } catch (e) {
//                                 //     print(e);
//                                 //   }
//                                 // },
//                                 icon: Icon(
//                                   Icons.phone_missed_outlined,
//                                   size: 36,
//                                   color: Colors.white,
//                                 )),
//                           ),
//                           SizedBox(
//                             height: 3,
//                           ),
//                           textTemplate(title: 'Kết thúc', color: Colors.white)
//                         ],
//                       ),
//                     ),
//                     Flexible(
//                       flex: 1,
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           CircleAvatar(
//                             backgroundColor: Color.fromARGB(255, 11, 72, 122),
//                             radius: 35,
//                             child: IconButton(
//                                 onPressed: onMic,
//                                 icon: Icon(
//                                   Icons.mic,
//                                   size: 30,
//                                   color: Colors.white.withOpacity(0.2),
//                                 )),
//                           ),
//                           SizedBox(
//                             height: 3,
//                           ),
//                           textTemplate(title: 'Mic', color: Colors.white)
//                         ],
//                       ),
//                     )
//                   ],
//                 )),
//             Spacer(
//               flex: 1,
//             )
//           ],
//         ));
//   }
// }

// class info_usercall extends StatelessWidget {
//   const info_usercall({
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Flexible(
//         flex: 3,
//         child: Container(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Flexible(
//                   flex: 2,
//                   child: CircleAvatar(
//                     backgroundColor: Colors.white,
//                     radius: 55,
//                   )),
//               SizedBox(
//                 height: 5,
//               ),
//               Flexible(
//                   flex: 1,
//                   child: Column(
//                     children: [
//                       textTemplate(
//                           title: 'Nguyễn minh Hiển',
//                           color: Colors.white,
//                           fontsize: 18),
//                       textTemplate(
//                           title: 'Cuộc gọi đến',
//                           color: Colors.white,
//                           fontsize: 16)
//                     ],
//                   ))
//             ],
//           ),
//         ));
//   }
// }
