import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login_components.dart';

class Startride extends StatefulWidget {
  const Startride({super.key});

  @override
  State<Startride> createState() => _StartrideState();
}

class _StartrideState extends State<Startride> {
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
            Image(image: AssetImage('assets/9.png')),
            SizedBox(width: screenWidth*0.28),
          ],
          bottom: TabBar(
            tabs: [
              Text(
                'Job Details',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF323232),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight*0.018,
                  ),
                ),
              ),
              Text(
                'Passenger Details',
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

        body: TabBarView(
          children: [
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.015),
              child: Column(
                children: [
                  SizedBox(height: screenHeight*0.010),
                  Container(
                    height: screenHeight*0.057,
                    width: screenWidth*0.9398,
                    color: Colors.white,
                    child: Row(
                      children: [
                        SizedBox(width: screenWidth*0.020),
                        Image(image: AssetImage('assets/10.png')),
                        SizedBox(width: screenWidth*0.020),
                        Text(
                          'Tap Here To View The Map',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight*0.016,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight*0.010),
                  Container(
                    height: screenHeight*0.097,
                    width:screenWidth *0.9398,
                    color: Colors.white,
                    child: Row(
                      children: [
                        SizedBox(width: screenWidth*0.009),
                        Container(
                          height: screenHeight*0.075,
                          width: screenWidth*0.42,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Color(0xFFA6A6A6),
                              width: 2,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Pickup',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF0B090A),
                                      fontWeight: FontWeight.w600,
                                      fontSize: screenHeight*0.012,
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight*0.005),
                                Text(
                                  'EH1 1AD, Edinburgh',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF0B090A),
                                      fontWeight: FontWeight.w400,
                                      fontSize: screenHeight*0.016,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: screenWidth*0.060),
                        Container(
                          height: screenHeight*0.075,
                          width: screenWidth*0.42,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Color(0xFFA6A6A6),
                              width: 2,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Drop off',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF0B090A),
                                      fontWeight: FontWeight.w600,
                                      fontSize: screenHeight*0.012,
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight*0.005),
                                Text(
                                  'TW6 1EW, LHR',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF0B090A),
                                      fontWeight: FontWeight.w400,
                                      fontSize: screenHeight*0.016,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight*0.010),
                  Container(
                    height: screenHeight*0.057,
                    width: screenWidth*0.98,
                    color: Colors.white,
                    child: Row(
                      children: [
                        SizedBox(width: 10),
                        Image(image: AssetImage('assets/2.png')),
                        SizedBox(width: 10),
                        Text(
                          'Pickup Date & Time',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w400,
                              fontSize: screenHeight*0.016,
                            ),
                          ),
                        ),
                        Spacer(),
                        Text(
                          '15 Jul’24 at 16:40',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w400,
                              fontSize: screenHeight*0.016,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    color: Colors.white,
                    height: screenHeight*0.138,
                    width: screenWidth*0.98,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: screenHeight*0.010),
                        Text(
                          'Driver Notes',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight*0.016,
                            ),
                          ),
                        ),
                        SizedBox(height: screenHeight*0.015),
                        Container(
                          height: screenHeight*0.070,
                          width: screenWidth*0.9366,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Color(0xFFA6A6A6),
                              width: 2,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              '2 Paxx, 4 Large Suitcases. 2 Cabin size \nSuitcase & 1 Carry-On',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: Color(0xFF323232),
                                  fontWeight: FontWeight.w400,
                                  fontSize: screenHeight*0.016,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight*0.010),
                  Container(
                    height: screenHeight*0.19,
                    width: screenWidth*0.9398,
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: screenHeight*0.010),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Follow on Job',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: Color(0xFF323232),
                                  fontWeight: FontWeight.w500,
                                  fontSize: screenHeight*0.016,
                                ),
                              ),
                            ),
                            Spacer(),
                            Switch(
                              value: false,
                              onChanged: (bool newValue) {},
                              activeThumbColor: Color(0xFFFFFFFF),
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Request a break',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: Color(0xFF323232),
                                  fontWeight: FontWeight.w500,
                                  fontSize: screenHeight*0.016,
                                ),
                              ),
                            ),
                            Spacer(),
                            Switch(
                              value: false,
                              onChanged: (bool newValue) {},
                              activeThumbColor: Color(0xFFFFFFFF),
                            ),
                          ],
                        ),
                        Center(
                          child: Container(
                            height: screenHeight*0.049,
                            width: screenWidth*0.9366,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Color(0xFFC73F3F),
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'Report Problem',
                                style: GoogleFonts.roboto(
                                  textStyle: TextStyle(
                                    color: Color(0xFFC73F3F),
                                    fontWeight: FontWeight.w500,
                                    fontSize: screenHeight*0.016,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight*0.010),
                  InkWell(
                    child: Button6(text: 'I’m Arrived'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Startride()),
                      );
                    },
                  ),
                ],
              ),
            ),

            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Container(
                      color: Colors.white,
                      height: screenHeight*0.088,
                      width: screenWidth*0.9398,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              height: screenHeight*0.056,
                              width: 57,
                              child: CircleAvatar(
                                radius: 28,
                                backgroundImage: AssetImage('assets/person.png'),
                              ),
                            ),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Passenger Name',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF0B233E),
                                      fontWeight: FontWeight.w500,
                                      fontSize: screenHeight*0.016,
                                    ),
                                  ),
                                ),
                                SizedBox(height: screenHeight*0.005),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      '3.0',
                                      style: GoogleFonts.roboto(
                                        textStyle: TextStyle(
                                          color: Color(0xFF323232),
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenHeight*0.018,
                                        ),
                                      ),
                                    ),
                                    Icon(Icons.star),
                                    Icon(Icons.star),
                                    Icon(Icons.star),
                                    Icon(Icons.star_border_sharp),
                                    Icon(Icons.star_border_sharp),

                                    SizedBox(width: 80),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight*0.010),
                    Container(
                      color: Colors.white,
                      height: screenHeight*0.112,
                      width: screenWidth*0.93,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Contact Number :',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF323232),
                                      fontWeight: FontWeight.w500,
                                      fontSize: screenHeight*0.016,
                                    ),
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  '+44 1234 13245 1234',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF323232),
                                      fontWeight: FontWeight.w500,
                                      fontSize: screenHeight*0.016,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: screenHeight*0.020),
                            Row(
                              children: [
                                Container(
                                  height: screenHeight*0.044,
                                  width: screenWidth*0.43,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Color(0xFFA6A6A6),
                                      width: 2,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Image(image: AssetImage('assets/12.png')),
                                        SizedBox(width: screenWidth*0.0310),
                                        Text(
                                          'Text Passenger',
                                          style: GoogleFonts.roboto(
                                            textStyle: TextStyle(
                                              color: Color(0xFF323232),
                                              fontWeight: FontWeight.w500,
                                              fontSize: screenHeight*0.016,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: screenWidth*0.0312),
                                Container(
                                  height: screenHeight*0.044,
                                  width: screenWidth*0.42,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Color(0xFFA6A6A6),
                                      width: 2,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Image(image: AssetImage('assets/13.png')),
                                        SizedBox(width: screenWidth*0.0310),
                                        Text(
                                          'Call Passenger',
                                          style: GoogleFonts.roboto(
                                            textStyle: TextStyle(
                                              color: Color(0xFF323232),
                                              fontWeight: FontWeight.w500,
                                              fontSize: screenHeight*0.016,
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
                    SizedBox(height: screenHeight*0.010),
                    Container(
                      color: Colors.white,
                      height: screenHeight*0.112,
                      width: screenWidth*0.9398,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text(
                              'Payment Method',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: Color(0xFF323232),
                                  fontWeight: FontWeight.w500,
                                  fontSize: screenHeight*0.016,
                                ),
                              ),
                            ),
                            SizedBox(height: screenHeight*0.020),
                            Row(
                              children: [
                                Container(
                                  height: screenHeight*0.044,
                                  width: screenWidth*0.4,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Color(0xFFA6A6A6),
                                      width: 2,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Image(image: AssetImage('assets/14.png')),
                                        SizedBox(width: 10),
                                        Text(
                                          'Card Payment',
                                          style: GoogleFonts.roboto(
                                            textStyle: TextStyle(
                                              color: Color(0xFF323232),
                                              fontWeight: FontWeight.w500,
                                              fontSize: screenHeight*0.016,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: screenWidth*0.062),
                                Container(
                                  height: screenHeight*0.044,
                                  width: screenWidth*0.4,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Color(0xFFA6A6A6),
                                      width: 2,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Image(image: AssetImage('assets/15.png')),

                                        SizedBox(width: screenWidth*0.04),
                                        Text(
                                          'Cash Payment',
                                          style: GoogleFonts.roboto(
                                            textStyle: TextStyle(
                                              color: Color(0xFF323232),
                                              fontWeight: FontWeight.w500,
                                              fontSize: screenHeight*0.016,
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
                    SizedBox(height: screenHeight*0.010),
                    Container(
                      height: screenHeight*0.121,
                      width: screenWidth*0.9398,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Safety Notes',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: Color(0xFF0B090A),
                                  fontWeight: FontWeight.w500,
                                  fontSize: screenHeight*0.016,
                                ),
                              ),
                            ),
                            SizedBox(height: screenHeight*0.010),
                            TextFormField(
                              decoration: InputDecoration(
                                hintText: 'None',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: Color(0xffA6A6A6),
                                  ),
                                ),
                                hintStyle: TextStyle(
                                  color: Color(0xFF323232),
                                  fontWeight: FontWeight.w400,
                                  fontSize: screenHeight*0.016,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight*0.010),
                    Container(
                      height: screenHeight*0.121,
                      width: screenWidth*0.9398,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Preferences',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: Color(0xFF0B090A),
                                  fontWeight: FontWeight.w500,
                                  fontSize: screenHeight*0.016,
                                ),
                              ),
                            ),
                            SizedBox(height: screenHeight*0.010),
                            TextFormField(
                              decoration: InputDecoration(
                                hintText: 'Quite Ride, No Conversation',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: Color(0xffA6A6A6),
                                  ),
                                ),
                                hintStyle: TextStyle(
                                  color: Color(0xFF323232),
                                  fontWeight: FontWeight.w400,
                                  fontSize: screenHeight*0.016,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
