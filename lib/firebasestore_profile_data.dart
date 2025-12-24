import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/show_fetched_data.dart';

import 'Utils.dart';
import 'login.dart';
import 'login_components.dart';

class FirestoreprofileData extends StatefulWidget {
  const FirestoreprofileData({super.key});

  @override
  State<FirestoreprofileData> createState() => _FirestoreprofileDataState();
}

class _FirestoreprofileDataState extends State<FirestoreprofileData> {
  final auth = FirebaseAuth.instance;
  bool loading = false;
  final postcontroller = TextEditingController();
  final phonecontroller = TextEditingController();
  final emailController = TextEditingController();
  final lastname = TextEditingController();

  final firestore = FirebaseFirestore.instance.collection('user info');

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
                      controller: postcontroller,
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
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'enter first name';
                        }
                        return null;
                      },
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
                      controller: lastname,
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
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'enter last name';
                        }
                        return null;
                      },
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
                      controller: phonecontroller,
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
            SizedBox(height: screenHeight * 0.080),

            InkWell(
              onTap: () {
                setState(() {
                  loading = true;
                });
                String id = FirebaseAuth.instance.currentUser!.uid;
                firestore
                    .doc(id)
                    .set({
                      'title': postcontroller.text.toString(),
                      'last name': lastname.text.toString(),
                      'email': emailController.text.toString(),
                      'uid': id,
                      'phone number': phonecontroller.text.toString(),
                    })
                    .then((value) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ShowFetchedData(),
                        ),
                      );
                      setState(() {
                        loading = false;
                        Utils().toastMessage('added');
                      });
                    })
                    .onError((error, stackTrace) {
                      Utils().toastMessage(error.toString());
                      setState(() {
                        loading = false;
                      });
                    });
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
                    'store data',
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

            Padding(
              padding: const EdgeInsets.all(80.0),
              child: InkWell(
                onTap: () {
                  auth.signOut().then((value) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    ).onError((error, stackTrace) {
                      Utils().toastMessage(error.toString());
                    });
                  });
                },
                child: Container(
                  height: screenHeight * 0.044,
                  width: 150,
                  decoration: BoxDecoration(
                    color: Color(0xFFFF6E4D),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: screenWidth * 0.050),
                      Image(image: AssetImage('assets/logout.png')),
                      SizedBox(width: screenWidth * 0.03),
                      Text(
                        'Logout',
                        style: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFFFFFFFF),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
