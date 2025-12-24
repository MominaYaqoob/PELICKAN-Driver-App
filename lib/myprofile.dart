import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Utils.dart';
import 'login.dart';
import 'login_components.dart';

class Myprofile extends StatefulWidget {
  const Myprofile({super.key});

  @override
  State<Myprofile> createState() => _MyprofileState();
}

class _MyprofileState extends State<Myprofile> {
  bool loading = false;
  final firstnamecontroller = TextEditingController();
  final lastnamecontroller = TextEditingController();
  final phonenumbercontroller = TextEditingController();
  final emailController = TextEditingController();
  final passwordcontroller = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance.collection('user info');
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [


// Expanded(
//                             child: Column(
//                               children: [
//                                 Container(
//                                   height: screenHeight * 0.090,
//                                   width: screenWidth * 0.99,
//
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         'First Name',
//                                         style: GoogleFonts.roboto(
//                                           textStyle: GoogleFonts.roboto(
//                                             textStyle: TextStyle(
//                                               color: Color(0xFF0B090A),
//                                               fontWeight: FontWeight.w500,
//                                               fontSize: screenHeight * 0.016,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(height: screenHeight * 0.010),
//                                       Text(
//                                         data['first name']?.toString() ?? 'N/A',
//                                         style: GoogleFonts.roboto(
//                                           textStyle: GoogleFonts.roboto(
//                                             textStyle: TextStyle(
//                                               color: Color(0xFF0B090A),
//                                               fontWeight: FontWeight.w500,
//                                               fontSize: screenHeight * 0.016,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 SizedBox(height: screenHeight * 0.010),
//
//                                 Container(
//                                   height: screenHeight * 0.090,
//                                   width: screenWidth * 0.99,
//
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         'Last Name',
//                                         style: GoogleFonts.roboto(
//                                           textStyle: GoogleFonts.roboto(
//                                             textStyle: TextStyle(
//                                               color: Color(0xFF0B090A),
//                                               fontWeight: FontWeight.w500,
//                                               fontSize: screenHeight * 0.016,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(height: screenHeight * 0.010),
//                                       Text(
//                                         data['last name']?.toString() ?? 'N/A',
//                                         style: GoogleFonts.roboto(
//                                           textStyle: GoogleFonts.roboto(
//                                             textStyle: TextStyle(
//                                               color: Color(0xFF0B090A),
//                                               fontWeight: FontWeight.w500,
//                                               fontSize: screenHeight * 0.016,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 SizedBox(height: screenHeight * 0.010),
//                                 Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Email',
//                                       style: GoogleFonts.roboto(
//                                         textStyle: GoogleFonts.roboto(
//                                           textStyle: TextStyle(
//                                             color: Color(0xFF0B090A),
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: screenHeight * 0.016,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(height: screenHeight * 0.010),
//                                     Text(
//                                       data['emai']?.toString() ?? 'N/A',
//                                       style: GoogleFonts.roboto(
//                                         textStyle: GoogleFonts.roboto(
//                                           textStyle: TextStyle(
//                                             color: Color(0xFF0B090A),
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: screenHeight * 0.016,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(height: screenHeight * 0.010),
//                                 Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Contact Number',
//                                       style: GoogleFonts.roboto(
//                                         textStyle: GoogleFonts.roboto(
//                                           textStyle: TextStyle(
//                                             color: Color(0xFF0B090A),
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: screenHeight * 0.016,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(height: screenHeight * 0.010),
//                                     Text(
//                                       data['phone number']?.toString() ?? 'N/A',
//                                       style: GoogleFonts.roboto(
//                                         textStyle: GoogleFonts.roboto(
//                                           textStyle: TextStyle(
//                                             color: Color(0xFF0B090A),
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: screenHeight * 0.016,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           );
//

            SizedBox(height: screenHeight * 0.010),

            SizedBox(height: screenHeight * 0.010),
            Container(
              height: screenHeight * 0.115,

              width: screenWidth * 0.99,
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.all(10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Gender',
                      style: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFF0B090A),
                          fontWeight: FontWeight.w500,
                          fontSize: screenHeight * 0.018,
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.010),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          height: screenHeight * 0.044,
                          width: screenWidth * 0.4,
                          decoration: BoxDecoration(
                            color: Color(0xFF0B233E),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.male_outlined, color: Colors.white),
                                Text(
                                  'Male',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFFFFFFFF),
                                      fontWeight: FontWeight.w500,
                                      fontSize: screenHeight * 0.018,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: screenWidth * 0.06),
                        Container(
                          height: screenHeight * 0.044,
                          width: screenWidth * 0.4,
                          decoration: BoxDecoration(
                            color: Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Color(0xFFA6A6A6)),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.female_outlined,
                                  color: Color(0xFF0B090A),
                                ),
                                Text(
                                  'Female',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF0B090A),
                                      fontWeight: FontWeight.w500,
                                      fontSize: screenHeight * 0.018,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.050),
            Button6(text: 'Update Profile'),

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
