import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart';

import 'Utils.dart';
import 'login.dart';
import 'login_components.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  // bool loading = false;
  //final _formKey = GlobalKey<FormState>();
  final firstnamecontroller = TextEditingController();
  final lastnamecontroller = TextEditingController();
  final usernamecontroller = TextEditingController();
  final phonenumbercontroller = TextEditingController();
  final emailController = TextEditingController();
  final passwordcontroller = TextEditingController();
  final usertypecontroller = TextEditingController();
  void creataccount(
    String firstname,
    String lastname,
    String username,
    String phonenumber,
    String email,
    String password,
    String usertype,
  ) async {
    try {
      Response response = await post(
        Uri.parse(
          'https://api.test.pelickandespatch.com:8443/user/user-signup',
        ),
        body: {
          'first_name': firstname,
          'last_name': lastname,
          'username': username,
          'phone_number': phonenumber,
          'email': email,
          'password': password,
          'user_type': usertype,
        },
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        print(data['first_name']);
        print('sign up sucessful');

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Login()),
          );


      } else {
        print('failed');
      }
    } catch (e) {
      print(e.toString());
    }
  }

  // FirebaseAuth auth = FirebaseAuth.instance;
  // final firestore = FirebaseFirestore.instance.collection('user info');
  // @override
  // void dispose() {
  //   super.dispose();
  //   emailController.dispose();
  //   passwordcontroller.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.040),
            Container1(text1: 'Driver Register', text2: 'Register with us.'),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                height: screenHeight * 0.099,
                width: screenWidth * 0.99,

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'First name',
                      style: GoogleFonts.roboto(
                        textStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFF0B090A),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.010),
                    TextFormField(
                      controller: firstnamecontroller,
                      decoration: InputDecoration(
                        hintText: 'Jhonny',
                        hintStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFFDBDBDB),
                            fontWeight: FontWeight.w400,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Color(0xFFA6A6A6)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.010),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                height: screenHeight * 0.099,
                width: screenWidth * 0.99,

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Last name',
                      style: GoogleFonts.roboto(
                        textStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFF0B090A),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.010),
                    TextFormField(
                      controller: lastnamecontroller,
                      decoration: InputDecoration(
                        hintText: 'Doe',
                        hintStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFFDBDBDB),
                            fontWeight: FontWeight.w400,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Color(0xFFA6A6A6)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.010),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                height: screenHeight * 0.099,
                width: screenWidth * 0.99,

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'username',
                      style: GoogleFonts.roboto(
                        textStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFF0B090A),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.010),
                    TextFormField(
                      controller: usernamecontroller,
                      decoration: InputDecoration(
                        hintText: '0300000000000',
                        hintStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFFDBDBDB),
                            fontWeight: FontWeight.w400,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Color(0xFFA6A6A6)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.010),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                height: screenHeight * 0.099,
                width: screenWidth * 0.99,

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Phone number',
                      style: GoogleFonts.roboto(
                        textStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFF0B090A),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.010),
                    TextFormField(
                      controller: phonenumbercontroller,
                      decoration: InputDecoration(
                        hintText: '0300000000000',
                        hintStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFFDBDBDB),
                            fontWeight: FontWeight.w400,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Color(0xFFA6A6A6)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Form(
            //   key: _formKey,
            // child:
            Column(
              children: [
                SizedBox(height: screenHeight * 0.010),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Email',
                        style: GoogleFonts.roboto(
                          textStyle: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF0B090A),
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.010),
                      TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: 'driver@globalairporttaxi.com',
                          hintStyle: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFFDBDBDB),
                              fontWeight: FontWeight.w700,
                              fontSize: screenHeight * 0.016,
                            ),
                          ),
                          suffixIcon: Icon(
                            //mail.png
                            Icons.email_outlined,
                            color: Color(0xFFA6A6A6),
                            size: 30,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Color(0xFFD6D6D6)),
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'enter email';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.010),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'password',
                        style: GoogleFonts.roboto(
                          textStyle: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF0B090A),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight * 0.016,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.010),

                      TextFormField(
                        controller: passwordcontroller,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: '******',
                          hintStyle: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFFDBDBDB),
                              fontWeight: FontWeight.w700,
                              fontSize: screenHeight * 0.016,
                            ),
                          ),
                          suffixIcon: Icon(
                            Icons.remove_red_eye_outlined,
                            color: Color(0xFFA6A6A6),
                            size: 30,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Color(0xFFA6A6A6)),
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'enter Password';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.010),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                height: screenHeight * 0.099,
                width: screenWidth * 0.99,

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'user_type',
                      style: GoogleFonts.roboto(
                        textStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFF0B090A),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.010),
                    TextFormField(
                      controller: usertypecontroller,
                      decoration: InputDecoration(
                        hintText: '0300000000000',
                        hintStyle: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFFDBDBDB),
                            fontWeight: FontWeight.w400,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Color(0xFFA6A6A6)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // ),
            SizedBox(height: screenHeight * 0.020),
            InkWell(

              onTap: () {
                creataccount(
                  firstnamecontroller.text.toString(),
                  lastnamecontroller.text.toString(),
                  usernamecontroller.text.toString(),
                  phonenumbercontroller.text.toString(),
                  emailController.text.toString(),
                  passwordcontroller.text.toString(),
                  usertypecontroller.text.toString(),
                );
              },
              child: Container(
                height: screenHeight * 0.044,
                width: screenWidth * 0.9398,
                decoration: BoxDecoration(
                  color: Color(0xFF222831),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    'Create Account',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFFFFFFFF),
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight * 0.016,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.015),
            Text(
              'Already have an Account?',
              style: GoogleFonts.roboto(
                textStyle: TextStyle(
                  color: Color(0xFF0B090A),
                  fontWeight: FontWeight.w500,
                  fontSize: screenHeight * 0.016,
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.015),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Login()),
                );
              },
              child: Button2(text: 'Login'),
            ),
            SizedBox(height: screenHeight * 0.060),
          ],
        ),
      ),
    );
  }
}

// Padding(
//               padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
//               child: Row(
//                 children: [
//                   Spacer(),
//                   Text(
//                     'Instead Phone',
//                     style: GoogleFonts.roboto(
//                       textStyle: TextStyle(
//                         color: Color(0xFF0B090A),
//                         fontWeight: FontWeight.w500,
//                         fontSize: screenHeight * 0.016,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
