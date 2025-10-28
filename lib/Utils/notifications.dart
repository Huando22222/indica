// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:fomes_mobile/Utils/utilities.dart';

// // Future<void> createPlantFoodNotification() async {
// //   await AwesomeNotifications().createNotification(
// //     content: NotificationContent(
// //       id: createUniqueId(),
// //       channelKey: 'basic_channel',
// //       title: '${Emojis.symbols_information} Buy Plant Food!!!',
// //       body: 'Florist at 123 Main St. has 2 in stock.',
// //       // bigPicture: 'asset://assets/notification_map.png',
// //       //notificationLayout: NotificationLayout.BigPicture,
// //     ),
// //   );
// // }
// Future<void> createNotification_Sche(
//     {required String title,
//     required String body,
//     List<NotificationActionButton>? actionButton}) async {
//   await AwesomeNotifications().createNotification(
//     content: NotificationContent(
//       id: createUniqueId(),
//       channelKey: 'sche_channel',
//       title: title,
//       body: body,
//       notificationLayout: NotificationLayout.BigText,

//       // bigPicture: 'asset://assets/notification_map.png',
//       //notificationLayout: NotificationLayout.BigPicture,
//     ),
//     actionButtons: actionButton,
//   );
// }

// Future<void> cancelScheduledNotifications() async {
//   await AwesomeNotifications().cancelAllSchedules();
// }
