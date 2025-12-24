import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Container1 extends StatelessWidget {
  final String text1;
  final String text2;
  const Container1({super.key, required this.text1, required this.text2});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.204,
      width: screenWidth*0.9,

      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: screenHeight*0.120,
              width: screenWidth*0.27,
              decoration: BoxDecoration(
                color: Color(0x26D48C00),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Image(image: AssetImage('assets/logo.png')),
            ),
            SizedBox(height: screenHeight*0.010),
            Text(
              text1,
              style: GoogleFonts.roboto(
                textStyle: TextStyle(
                  color: Color(0xFF0B090A),
                  fontWeight: FontWeight.w700,
                  fontSize: screenHeight*0.024,
                ),
              ),
            ),

            Text(
              text2,
              style: GoogleFonts.roboto(
                textStyle: TextStyle(
                  color: Color(0xFF0B090A),
                  fontWeight: FontWeight.w500,
                  fontSize: screenHeight*0.015,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Container2 extends StatelessWidget {
  Container2({super.key});
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 10.0),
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
                  fontSize: screenHeight*0.016,
                ),
              ),
            ),
          ),
          SizedBox(height:screenHeight* 0.010),
          TextFormField(
            controller: emailController,
            decoration: InputDecoration(
              hintText: 'driver@globalairporttaxi.com',
              hintStyle: GoogleFonts.roboto(
                textStyle: TextStyle(
                  color: Color(0xFFDBDBDB),
                  fontWeight: FontWeight.w700,
                  fontSize: screenHeight*0.016,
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
    );
  }
}

class Container3 extends StatelessWidget {
  final String text;
  Container3({super.key, required this.text});
  final _formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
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
            controller: passwordController,
            obscureText: true,
            decoration: InputDecoration(
              hintText: '******',
              hintStyle: GoogleFonts.roboto(
                textStyle: TextStyle(
                  color: Color(0xFFDBDBDB),
                  fontWeight: FontWeight.w700,
                  fontSize: screenHeight*0.016,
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
    );
  }
}

class Button6 extends StatelessWidget {
  final String text;
  const Button6({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.044,
      width: screenWidth*0.9398,
      decoration: BoxDecoration(
        color: Color(0xFF222831),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          text,
          style: GoogleFonts.roboto(
            textStyle: TextStyle(
              color: Color(0xFFFFFFFF),
              fontWeight: FontWeight.w500,
              fontSize: screenHeight*0.016,
            ),
          ),
        ),
      ),
    );
  }
}

class Button2 extends StatelessWidget {
  final String text;
  const Button2({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.044,
      width: screenWidth*0.9398,
      decoration: BoxDecoration(
        color: Color(0x26D48C00),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          text,
          style: GoogleFonts.roboto(
            textStyle: TextStyle(
              color: Color(0xFF222831),
              fontWeight: FontWeight.w700,
              fontSize: screenHeight*0.016,
            ),
          ),
        ),
      ),
    );
  }
}

class Container4 extends StatelessWidget {
  final String text;
  const Container4({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        height: screenHeight*0.099,
        width: screenWidth*0.99,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text,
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
              decoration: InputDecoration(
                hintText: 'Jhonny Doe',
                hintStyle: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFFDBDBDB),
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
          ],
        ),
      ),
    );
  }
}
