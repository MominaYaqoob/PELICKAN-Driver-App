import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';

import 'login.dart';
import 'login_components.dart';

class Opt extends StatefulWidget {
  const Opt({super.key});

  @override
  State<Opt> createState() => _OptState();
}

class _OptState extends State<Opt> {
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), () {
      Navigator.push(context, MaterialPageRoute(builder: (context) =>Login()));
    });
  }

  final _pinController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenHeight*0.015),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image(
                  image: AssetImage('assets/Image.png'),
                  height: screenHeight*0.300,
                  width: screenWidth*0.56,
                ),
              ),
              SizedBox(height: screenHeight*0.020),
              Text(
                'Verification Code',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w700,
                    fontSize: screenHeight*0.016,
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.020),
              Text(
                'A verification code has been sent to your email address.',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w400,
                    fontSize: screenHeight*0.016,
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.030),
              Center(
                child: Pinput(
                  length: 4,
                  controller: _pinController,
                  defaultPinTheme: PinTheme(
                    height: screenHeight*0.071,
                    width: screenWidth*0.15,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xFFA6A6A6), width: 1.6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  pinAnimationType: PinAnimationType.scale,
                ),
              ),
              SizedBox(height: screenHeight*0.020),
              Center(
                child: Text(
                  'Didn’t you receive any code ?',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF0B090A),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.016,
                    ),
                  ),
                ),
              ),
            
              SizedBox(height: screenHeight*0.020),
              InkWell(
                child: Button2(text: 'Resend Code'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>Login())
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
