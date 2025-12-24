import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/Utils.dart';
import 'package:pelickan_driver_app/changepassword.dart';
import 'package:pelickan_driver_app/login.dart';

import 'home_page.dart';
import 'login_components.dart';
import 'newpassword.dart' show Newpassword;

class Forgetpassword extends StatefulWidget {
  const Forgetpassword({super.key});

  @override
  State<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends State<Forgetpassword> {
  final emailController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image(image: AssetImage('assets/Foreget Password.png')),
              ),
              SizedBox(height: screenHeight*0.010),
              Text(
                'Forgot Password?',
                style: GoogleFonts.roboto(
                  textStyle: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF0B090A),
                      fontWeight: FontWeight.w700,
                      fontSize: screenHeight*0.016,
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.010),
              Text(
                'No problem! Kindly provide your email address below, \nand well send you a code to reset your password.',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF0B090A),
                    fontWeight: FontWeight.w400,
                    fontSize: screenHeight*0.016,
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.040),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your Email',
                    style: GoogleFonts.roboto(
                      textStyle: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFF0B090A),
                          fontWeight: FontWeight.w500,
                          fontSize: screenHeight*0.016,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight*0.010),
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: 'driver@globalairporttaxi.com',
                      hintStyle: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFF0B090A),
                          fontWeight: FontWeight.w400,
                          fontSize: screenHeight*0.016,
                        ),
                      ),
                      suffixIcon: Icon(
                        Icons.email_outlined,
                        color: Color(0xFFA6A6A6),
                        size: 30,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Color(0xFCDBDBDB)),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight*0.020),
              InkWell(
                child: Button6(text: 'Send'),
                onTap: () {
             auth.sendPasswordResetEmail(email: emailController.text.toString()).then((value){
               Utils().toastMessage('we have send you email to recover password , please click on email');
               Navigator.push(context, MaterialPageRoute(builder: (context) => Newpassword()),);
             }).onError((error, stackTrace){
               Utils().toastMessage(error.toString());
             });
                },
              ),
              SizedBox(height: screenHeight*0.020),
              Center(
                child: Text(
                  'Remember Your Password? ',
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
                child: Button2(text: 'Login'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Login()),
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
