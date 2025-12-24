import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pelickan_driver_app/home_page.dart';
import 'package:pelickan_driver_app/login.dart';
import 'package:pelickan_driver_app/myprofile.dart';

import 'firebasestore_profile_data.dart';


class SplashServices{
  void isLogin(BuildContext context){
    final auth =FirebaseAuth.instance;
    final user= auth.currentUser;
    if(user !=null){
      Timer(Duration(seconds: 3), () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) =>Myprofile()),
        );
      });

    }else{
      Timer(Duration(seconds: 3), () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Login()),
        );
      });
    }
  }
}