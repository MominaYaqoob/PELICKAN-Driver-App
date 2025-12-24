import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/home_components.dart';
import 'Utils.dart';
import 'changepassword.dart';
import 'document.dart';
import 'login.dart';
import 'myprofile.dart';
import 'notification.dart';

class Bookinghistory extends StatefulWidget {
  const Bookinghistory({super.key});

  @override
  State<Bookinghistory> createState() => _BookinghistoryState();
}

class _BookinghistoryState extends State<Bookinghistory> {
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Image(image: AssetImage('assets/9.png')),
          SizedBox(width: screenWidth*0.23),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => notifaction()),
              );
            },

            child: Icon(CupertinoIcons.bell),
          ),
        ],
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Container(
                height: screenHeight*0.040,
                width: screenWidth*0.9390,
                decoration: BoxDecoration(
                  color: Color(0x26D48C00),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'TOTAL RATING',
                        style: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFF323232),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight*0.016,
                          ),
                        ),
                      ),
                      SizedBox(width: screenWidth*0.2600),
                      Padding(
                        padding:EdgeInsets.symmetric(vertical: screenHeight*0.002),
                        child: Text(
                          '3.0',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight*0.016,
                            ),
                          ),
                        ),
                      ),
                      Icon(Icons.star),
                      Icon(Icons.star),
                      Icon(Icons.star),
                      Icon(Icons.star_border_sharp, color: Color(0xff9E9E9E)),
                      Icon(Icons.star_border, color: Color(0xff9E9E9E)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.020),
              Box2(),
              SizedBox(height: screenHeight*0.020),
              Box2(),
              SizedBox(height: screenHeight*0.020),
              Box2(),
            ],
          ),
        ),
      ),
    );
  }
}
