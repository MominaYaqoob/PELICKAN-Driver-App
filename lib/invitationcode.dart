import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/home_page.dart';
import 'package:pelickan_driver_app/opt.dart';

import 'login_components.dart';

class Invitationcode extends StatefulWidget {
  const Invitationcode({super.key});

  @override
  State<Invitationcode> createState() => _InvitationcodeState();
}

class _InvitationcodeState extends State<Invitationcode> {
  final emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Center(
                child: Image(image: AssetImage('assets/Invitation Code.png')),
              ),
              SizedBox(height: screenHeight*0.030),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Enter invitation code',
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
                      hintText: 'esdf1254sS545SDcc516',
                      hintStyle: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFFA6A6A6),
                          fontWeight: FontWeight.w400,
                          fontSize: screenHeight*0.016,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Color(0xFFA6A6A6)),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight*0.015),
                  InkWell(
                    child: Button6(text: 'Submit'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Opt()),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
