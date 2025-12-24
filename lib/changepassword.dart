import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/newpassword.dart';

import 'home_page.dart';
import 'login_components.dart';

class Changepassword extends StatefulWidget {
  const Changepassword({super.key});

  @override
  State<Changepassword> createState() => _ChangepasswordState();
}

class _ChangepasswordState extends State<Changepassword> {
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
                child: Image(image: AssetImage('assets/Change Password.png')),
              ),
              SizedBox(height: screenHeight*0.010),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Change Password?',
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
              ),
              SizedBox(height: screenHeight*0.018),
              Container3(text: 'Current Password'),
              SizedBox(height: screenHeight*0.010),
              Container3(text: 'New Password'),
              SizedBox(height: screenHeight*0.010),
              Container3(text: 'Confirm Password'),
              SizedBox(height: screenHeight*0.020),
              InkWell(
                child: Button6(text: 'Save changes'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Newpassword()),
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
