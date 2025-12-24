import 'dart:async';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:pelickan_driver_app/login.dart';
import 'package:pelickan_driver_app/splashscreen_sevices.dart';

class Splash2 extends StatefulWidget {
  const Splash2({super.key});

  @override
  State<Splash2> createState() => _Splash2State();
}

class _Splash2State extends State<Splash2> {
  // @override
  // SplashServices splashScreen = SplashServices();
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(
      const Duration(seconds: 5),
          () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Login()),
      ),
    );
  }
  @override

  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Color(0x33D9D9D9),
      body: Stack(
        children: [
          Image(image: AssetImage('assets/background.png'), fit: BoxFit.fill),
          Positioned(
            left: 10,
            top: 250,
            child: Image(image: AssetImage('assets/splash2.png')),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Image(
              image: AssetImage('assets/background3.png'),
              height: screenHeight*0.0412,
              width: screenWidth*0.9497,
            ),
          ),
        ],
      ),
    );
  }
}
