import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
class NotificationPermission extends StatefulWidget {
  const NotificationPermission({super.key});
  @override
  State<NotificationPermission> createState() => _NotificationPermissionState();
}
class _NotificationPermissionState extends State<NotificationPermission> {
  void initState() {
    super.initState();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("onMessage:$message");

    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("onMessageopenedapp:$message");
    });}

  //  String payloadData = jsonEncode(message.data);
    //     if (message.notification != null) {
    //       Pushnotification.showSimpleNotification(
    //         title: message.notification!.title!,
    //         body: message.notification!.body!,
    //         payload: payloadData,
    //       );
    //     }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal),

      body: Center(child: Text('Notification permission')),
    );
  }
}

// Future<void> handle(RemoteMessage message) async {
//   print(('Title:${message.notification?.title}'));
//   print(('Body:${message.notification?.body}'));
//   print(('Token:${message.data}'));
// }
//
//
// class FirebaseApi {
//   FirebaseMessaging messages = FirebaseMessaging.instance;
//
//
//
//   void handleMessage(RemoteMessage? message) {
//     if (message == null) return;
//     navigatorKey.currentState?.pushNamed(
//       NotificationScreen.route,
//       arguments: message,
//     );
//     FirebaseMessaging.instance.getInitialMessage().then(handleMessage);
//     FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
//     print(('Title:${message.notification?.title}'));
//     FirebaseMessaging.onBackgroundMessage(handle);
//   }
//
//   Future initPushNotifaction() async {
//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//           alert: true,
//           badge: true,
//           sound: true,
//         );
//   }
//
//   Future<void> initNotifications() async {
//     await messages.requestPermission();
//     final fCMToken = await messages.getToken();
//     print(('Token:$fCMToken'));
//     FirebaseMessaging.onBackgroundMessage(handle);
//     initPushNotifaction();
//   }
// }

//NotificationServices notificationServices = NotificationServices();
// @override
// void initState() {
//   // TODO: implement initState
//   super.initState();
//   notificationServices.requestNotificationPermission();
//    notificationServices.firebaseInit(context);
//   //notificationServices.isTokenRefresh();
//   notificationServices.getDeviceToken().then((value) {
//     if (kDebugMode) {
//       print('device token');
//       print(value);
//     }
//   });
// }

// body:
// Center(
//   child: TextButton(onPressed: (){
//
//     notificationServices.getDeviceToken().then((value)async{
//
//       var data = {
//         'to' : 'cyhVUpz_RvS5Nlu_uRLPEM:APA91bEmhNwQJoTdBV17T60DUGJUWnMNcUgX3ndnhJ4rcva9WrRNX0NcA93EtfKi1hDEmKBOAQ1RgBqb4iTCBEFKSS6SG1xU6cMwOv7gqYX1Xv5JCTtQ8eg',
//         'notification' : {
//           'title' : 'hkjuujgbghy' ,
//           'body' : 'bvbcbvgf' ,
//           "sound": "jetsons_doorbell.mp3"
//         },
//         'android': {
//           'notification': {
//             'notification_count': 23,
//           },
//         },
//         'data' : {
//           'type' : 'msj' ,
//           'id' : 'mbnvghfj'
//         }
//       };
//
//       await http.post(Uri.parse('https://fcm.googleapis.com/fcm/send'),
//           body: jsonEncode(data) ,
//           headers: {
//             'Content-Type': 'application/json; charset=UTF-8',
//             'Authorization' : 'key=BMdVGQl3pkje2kW_KJLMz5MyY67ny5NKvdSdkD6yPAp9pJsAVdXuCvfjcrFQDqCxllUqrGAGY_FMN-WMEOt1Tw0'
//           }
//       ).then((value){
//         if (kDebugMode) {
//           print(value.body.toString());
//         }
//       }).onError((error, stackTrace){
//         if (kDebugMode) {
//           print(error);
//         }
//       });
//     });
//   },
//       child: Text('Send Notifications')),
// ),

// class NotificationServices {
//   FirebaseMessaging messages = FirebaseMessaging.instance;
//
//   // final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   //     FlutterLocalNotificationsPlugin();
//
//   void requestNotificationPermission() async {
//     NotificationSettings settings = await messages.requestPermission(
//       alert: true,
//       announcement: true,
//       carPlay: true,
//       criticalAlert: true,
//       provisional: true,
//       sound: true,
//     );
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       print('user granted permission');
//     } else if (settings.authorizationStatus ==
//         AuthorizationStatus.provisional) {
//       print('user granted provisional permission');
//     } else {
//       print('user denial permission');
//     }
//   }
//
//
//
//   // void initLocalNotifications(
//   //   BuildContext context,
//   //   RemoteMessage message,
//   // ) async {
//   //   var androidInitializationSettings = const AndroidInitializationSettings(
//   //     '@mipmap/ic_launcher',
//   //   );
//   //   var iosInitializationSettings = const DarwinInitializationSettings();
//   //
//   //   var initializationSetting = InitializationSettings(
//   //     android: androidInitializationSettings,
//   //     iOS: iosInitializationSettings,
//   //   );
//   //   await _flutterLocalNotificationsPlugin.initialize(
//   //     initializationSetting,
//   //     onDidReceiveBackgroundNotificationResponse: (payload) {},
//   //   );
//   // }
//
//
//
//   void firebaseInit(BuildContext context) {
//     FirebaseMessaging.onMessage.listen((message) {
//    if (kDebugMode) {
//         print(message.notification!.title.toString());
//         print(message.notification!.body.toString());
//     }
//       // showNotification(message);
//   });
//   }
//
//   // Future<void> showNotification(RemoteMessage message) async {
//   //   AndroidNotificationChannel channel = AndroidNotificationChannel(
//   //     Random.secure().nextInt(10000).toString(),
//   //     'High Importance Notificatioon',
//   //     importance: Importance.max,
//   //   );
//   //
//   //   AndroidNotificationDetails androidNotificationDetails =
//   //       AndroidNotificationDetails(
//   //         channel.id.toString(),
//   //         channel.name.toString(),
//   //         channelDescription: 'your channel description',
//   //         importance: Importance.high,
//   //         priority: Priority.high,
//   //        // playSound: true,
//   //         ticker: 'ticker',
//   //       );
//   //
//   //   const DarwinNotificationDetails darwinNotificationDetails =
//   //       DarwinNotificationDetails(
//   //         presentAlert: true,
//   //         presentBadge: true,
//   //         presentSound: true,
//   //       );
//   //
//   //   NotificationDetails notificationDetails = NotificationDetails(
//   //     android: androidNotificationDetails,
//   //     iOS: darwinNotificationDetails,
//   //   );
//   //
//   //   Future.delayed(Duration.zero, () {
//   //     _flutterLocalNotificationsPlugin.show(
//   //      0,
//   //       message.notification!.title.toString(),
//   //       message.notification!.body.toString(),
//   //       notificationDetails,
//   //     );
//   //   });
//   // }
//   //
//
//
//   Future<String> getDeviceToken() async {
//     String? token = await messages.getToken();
//     return token!;
//   }
//
//   void isTokenRefresh() async {
//     messages.onTokenRefresh.listen((event) {
//       event.toString();
//     });
//   }
// }
