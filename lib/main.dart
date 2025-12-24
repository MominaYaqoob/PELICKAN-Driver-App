import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pelickan_driver_app/notification_permission.dart' show NotificationPermission, FirebaseApi;
import 'package:pelickan_driver_app/notificationscreen.dart';
import 'firebase_options.dart';
import 'notification_permission.dart' show NotificationPermission;

final GlobalKey<NavigatorState> navegatorkey=GlobalKey();
Future bg_notification(RemoteMessage message)async{
  if(message.notification!=null){
    print('message recived');
  }
}
void main() async{
WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  String? token=await FirebaseMessaging.instance.getToken();
  print('fcm token:$token');
  FirebaseMessaging.onBackgroundMessage(bg_notification);

  final message=await FirebaseMessaging.instance.getInitialMessage();
// Pushnotification.init();
// Pushnotification.localNotiInit();
  if(message!=null){
    Future.delayed(Duration(seconds: 1),(){
navegatorkey.currentState!.pushNamed("/message",arguments: message);
    });
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      navigatorKey: navegatorkey,
          debugShowCheckedModeBanner: false,
      routes: {
           "/":(context)=>const NotificationPermission(),
        "/message":(context)=>NotificationScreen()
      },
        );

  }
}





//void main() async{
// WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   runApp(const MyApp());
// }
// // @pragma('vm:entry-point')
// // Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message)async {
// //   await Firebase.initializeApp();
// //   print(message.notification!.title.toString());
// // }