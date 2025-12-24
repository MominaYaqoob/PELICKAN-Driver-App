import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'invitationcode.dart';
import 'login_components.dart';

class Newpassword extends StatefulWidget {
  const Newpassword({super.key});

  @override
  State<Newpassword> createState() => _NewpasswordState();
}

class _NewpasswordState extends State<Newpassword> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image(image: AssetImage('assets/Change Password.png')),
              ),
              SizedBox(height: screenHeight*0.010),
              Text(
                'New Password',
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
              Text(
                'In order to protect your account, make sure your password:\n . Is longer than 7 characters\n . Does not match or significantly contain your username, \n   e.g. do not use ‘username123’\n . Is not a member of this list of common passwords',
                style: GoogleFonts.roboto(
                  textStyle: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF0B090A),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight*0.014,
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.018),
              Container3(text: 'Enter New Password'),
              SizedBox(height: screenHeight*0.010),
              Container3(text: 'Confirm Password'),
              SizedBox(height: screenHeight*0.020),
              InkWell(
                child: Button6(text: 'Submit'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Invitationcode()),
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
