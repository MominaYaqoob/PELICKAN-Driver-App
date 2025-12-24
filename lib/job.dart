import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Utils.dart';
import 'changepassword.dart';
import 'document.dart';
import 'home_components.dart';
import 'login.dart';
import 'myprofile.dart';
import 'notification.dart';

class Job extends StatefulWidget {
  const Job({super.key});

  @override
  State<Job> createState() => _JobState();
}

class _JobState extends State<Job> {
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          actions: [
            Image(image: AssetImage('assets/cabrely.png')),
            SizedBox(width: screenWidth*0.630),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => notifaction()),
                );
              },
              child: Icon(CupertinoIcons.bell),
            ),
            SizedBox(width: screenWidth*0.01),
          ],
          bottom: TabBar(
            tabs: [
              Text(
                'Accepted Jobs',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight*0.018,
                  ),
                ),
              ),
              Text(
                'Offer Jobs',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight*0.018,
                  ),
                ),
              ),
            ],
            indicatorColor: Colors.black,
          ),
        ),

        drawer: Drawer(
          child: ListView(
            children: [
              SizedBox(height: screenHeight*0.020),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.015),
                child: Row(
                  children: [
                    InkWell(child: Icon(Icons.arrow_back)),
                    SizedBox(width: screenWidth*0.010),
                    Image(image: AssetImage('assets/9.png')),
                  ],
                ),
              ),
              SizedBox(height: screenHeight*0.025),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.015),
                child: Row(
                  children: [
                    Container(
                      height: screenHeight*0.056,
                      width: screenWidth*0.7,
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage('assets/person.png'),
                          ),
                          SizedBox(width: screenWidth*0.04),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                'DRIVER NAME',
                                style: GoogleFonts.roboto(
                                  textStyle: TextStyle(
                                    color: Color(0xFF0B233E),
                                    fontWeight: FontWeight.w500,
                                    fontSize: screenHeight*0.016,
                                  ),
                                ),
                              ),
                              Text(
                                '+44 1234 12345 1324',
                                style: GoogleFonts.roboto(
                                  textStyle: TextStyle(
                                    color: Color(0xFF0B233E),
                                    fontWeight: FontWeight.w500,
                                    fontSize: screenHeight*0.016,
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
                        fontSize: screenHeight*0.016,
                      ),
                    ),
                  ),
                ),
              ),
              Divider(),
              ListTile(
                leading: Image(image: AssetImage('assets/2.png')),
                title: Text(
                  'Working Hours',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF323232),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.016,
                    ),
                  ),
                ),
              ),
              Divider(),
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
                        fontSize: screenHeight*0.016,
                      ),
                    ),
                  ),
                ),
              ),
              Divider(),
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
                        fontSize: screenHeight*0.016,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.020),
              ListTile(
                leading: Image(image: AssetImage('assets/5.png')),
                title: Text(
                  'About Us',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF323232),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.016,
                    ),
                  ),
                ),
              ),
              Divider(),
              ListTile(
                leading: Image(image: AssetImage('assets/6.png')),
                title: Text(
                  'Agreement',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF323232),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.016,
                    ),
                  ),
                ),
              ),
              Divider(),
              ListTile(
                leading: Image(image: AssetImage('assets/7.png')),
                title: Text(
                  'Privacy Policy',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF323232),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.016,
                    ),
                  ),
                ),
              ),
              Divider(),
              ListTile(
                leading: Image(image: AssetImage('assets/8.png')),
                title: Text(
                  'Terms & Conditions',
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF323232),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.016,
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
                    height: screenHeight*0.044,
                    width: screenWidth*0.039,
                    decoration: BoxDecoration(
                      color: Color(0xFFFF6E4D),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: screenWidth*0.050),
                        Image(image: AssetImage('assets/logout.png')),
                        SizedBox(width: screenWidth*0.03),
                        Text(
                          'Logout',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFFFFFFFF),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight*0.016,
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
        body: TabBarView(
          children: [

            SingleChildScrollView(child: Column(children: [
              SizedBox(height: screenHeight*0.01,),
              Box(),SizedBox(height: screenHeight*0.005,), Box()
            ])),

            SingleChildScrollView(
              child: Column(children: [Box1(),
                SizedBox(height: screenHeight*0.005,),Box1(), SizedBox(height: screenHeight*0.005,),Box1()]),
            ),
          ],
        ),
      ),
    );
  }
}
