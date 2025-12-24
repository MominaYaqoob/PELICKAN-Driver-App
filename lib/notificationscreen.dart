import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';


class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _State();
}

class _State extends State<NotificationScreen> {
  Map payload={};
  @override
  Widget build(BuildContext context) {
    final data=ModalRoute.of(context)!.settings.arguments;
    if(data is RemoteMessage){
      payload=data.data;
    }
    // if(data is NotificationResponse){
    //   payload=jsonDecode(data.payload!);
    // }
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal,),
      body: Center(
        child: Column(
          children: [
            Center(child: Text('messsage is :${payload.toString()}')),

            // Text('Title:${ModalRoute.of(context)!.settings.arguments..title}'),
            // Text('Body:${messages.notification?body}'),
            // Text('${messages.data}'),
          ],
        ),
      ),
    );
  }
}

//NotificationScreen
