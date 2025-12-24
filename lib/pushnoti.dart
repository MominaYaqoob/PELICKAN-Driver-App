// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
// import 'main.dart';
//
// class Pushnotification {
//   static final _firebaseMessaging = FirebaseMessaging.instance;
//   static final FlutterLocalNotificationsPlugin
//   _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//   static Future init() async {
//     await _firebaseMessaging.requestPermission(
//       alert: true,
//       announcement: true,
//       carPlay: true,
//       criticalAlert: true,
//       provisional: true,
//       sound: true,
//       badge: true,
//     );
//   }
//
//   static Future localNotiInit() async {
//     const AndroidInitializationSettings initializationSettingsAndroid =
//         AndroidInitializationSettings('@mipmap/ic_launcher');
//     final InitializationSettings initializationSettings =
//         InitializationSettings(android: initializationSettingsAndroid);
//     _flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//           AndroidFlutterLocalNotificationsPlugin
//         >()!
//         .requestNotificationsPermission();
//
//     // _flutterLocalNotificationsPlugin.initialize(
//     //   initializationSettings,
//     //   onDidReceiveBackgroundNotificationResponse: onNotificationTap,//(payload) {}
//     //   onDidReceiveNotificationResponse: onNotificationTap,//(payload) {}
//     // );
//
//      }
//     void onNotificationTap(NotificationResponse notificationResponse){
//       navegatorkey.currentState!.pushNamed("/message",arguments: notificationResponse);
//   }
//   static Future showSimpleNotification({
//     required String title,
//     required String body,
//     required String payload,
//   }) async {
//     const AndroidNotificationDetails androidNotificationDetails =
//     AndroidNotificationDetails('your channel id', 'your channel name',
//         channelDescription: 'your channel description',
//         importance: Importance.max,
//         priority: Priority.high,
//         ticker: 'ticker');
//     const NotificationDetails notificationDetails =
//     NotificationDetails(android: androidNotificationDetails);
//     await _flutterLocalNotificationsPlugin
//         .show(0, title, body, notificationDetails, payload: payload);
//   }
// }