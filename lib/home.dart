import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/Utils.dart';
import 'package:pelickan_driver_app/changepassword.dart';
import 'package:pelickan_driver_app/document.dart';
import 'package:pelickan_driver_app/login.dart';
import 'package:pelickan_driver_app/myprofile.dart';

import 'home_components.dart';
import 'notification.dart';

class Homemain extends StatefulWidget {
  const Homemain({super.key});

  @override
  State<Homemain> createState() => _HomeState();
}

class _HomeState extends State<Homemain> {
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Image(image: AssetImage('assets/cabrely.png')),
          SizedBox(width: screenWidth * 0.56),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => notifaction()),
              );
            },
            child: Icon(CupertinoIcons.bell),
          ),
          SizedBox(width: screenWidth * 0.05),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            SizedBox(height: screenHeight * 0.020),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.015),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(child: Icon(Icons.arrow_back)),
                  SizedBox(width: screenWidth * 0.010),
                  Image(image: AssetImage('assets/9.png')),
                ],
              ),
            ),
            SizedBox(height: screenHeight * 0.025),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.015),
              child: Row(
                children: [
                  Container(
                    height: screenHeight * 0.056,
                    width: screenWidth * 0.7,
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: AssetImage('assets/person.png'),
                        ),
                        SizedBox(width: screenWidth * 0.04),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'DRIVER NAME',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: Color(0xFF0B233E),
                                  fontWeight: FontWeight.w500,
                                  fontSize: screenHeight * 0.016,
                                ),
                              ),
                            ),
                            Text(
                              '+44 1234 12345 1324',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: Color(0xFF0B233E),
                                  fontWeight: FontWeight.w500,
                                  fontSize: screenHeight * 0.016,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Myprofile()),
                );
              },
              child: ListTile(
                leading: Image(image: AssetImage('assets/1.png')),
                title: Text(
                  'My Profile',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF323232),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),
              ),
            ),
            Divider(height: 0.2),
            ListTile(
              leading: Image(image: AssetImage('assets/2.png')),
              title: Text(
                'Working Hours',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.016,
                  ),
                ),
              ),
            ),
            Divider(height: 0.2),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Changepassword()),
                );
              },
              child: ListTile(
                leading: Image(image: AssetImage('assets/3.png')),
                title: Text(
                  'Change Password',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF323232),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),
              ),
            ),
            Divider(height: 0.2),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Document()),
                );
              },
              child: ListTile(
                leading: Image(image: AssetImage('assets/4.png')),
                title: Text(
                  'Documents',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF323232),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.004),
            ListTile(
              leading: Image(image: AssetImage('assets/5.png')),
              title: Text(
                'About Us',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.016,
                  ),
                ),
              ),
            ),
            Divider(height: 0.2),
            ListTile(
              leading: Image(image: AssetImage('assets/6.png')),
              title: Text(
                'Agreement',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.016,
                  ),
                ),
              ),
            ),
            Divider(height: 0.2),
            ListTile(
              leading: Image(image: AssetImage('assets/7.png')),
              title: Text(
                'Privacy Policy',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.016,
                  ),
                ),
              ),
            ),
            Divider(height: 0.2),
            ListTile(
              leading: Image(image: AssetImage('assets/8.png')),
              title: Text(
                'Terms & Conditions',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.016,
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
                  width: screenWidth * 0.039,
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenHeight * 0.010),
              Stack(
                children: [
                  Container(
                    height: screenHeight * 0.169,
                    width: screenWidth * 3.98,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Image(
                      image: AssetImage('assets/car.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    height: screenHeight * 0.169,
                    width: screenWidth * 3.98,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.black.withOpacity(0.5),
                    ),

                    child: Center(
                      child: Text(
                        'Complete 100 Jobs\nGet £ 50.00 Reward',
                        style: GoogleFonts.fasterOne(
                          textStyle: TextStyle(
                            color: Color(0xFFFFFFFF),
                            fontWeight: FontWeight.w400,
                            fontSize: screenHeight * 0.024,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.020),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      box(
                        text1: 'Total Earning',
                        text2: '£ 3100.00',
                        image: 'assets/image1.png',
                        color: Color(0xFFE3E4FF),
                      ),
                      SizedBox(width: screenWidth * 0.019),
                      box(
                        text1: 'Scheduled Jobs',
                        text2: '10',
                        image: 'assets/iimage2.png',
                        color: Color(0xFFD6F0FD),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.020),
                  Row(
                    children: [
                      box(
                        text1: 'Completed Jobs',
                        text2: '10',
                        image: 'assets/image3.png',
                        color: Color(0xFFD6FDD9),
                      ),
                      SizedBox(width: screenWidth * 0.019),
                      box(
                        text1: 'Canceled Jobs',
                        text2: '04',
                        image: 'assets/image4.png',
                        color: Color(0xFFFEE4E2),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.0230),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.019),
                child: Text(
                  'Next Scheduled Job',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF0B090A),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight * 0.018,
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.018),
              Box(),
            ],
          ),
        ),
      ),
    );
  }
}
