import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/startride.dart';
import 'package:slide_countdown/slide_countdown.dart';

import 'login_components.dart';

class Viewjobdetails extends StatefulWidget {
  const Viewjobdetails({super.key});

  @override
  State<Viewjobdetails> createState() => _ViewjobdetailsState();
}

class _ViewjobdetailsState extends State<Viewjobdetails> {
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
            SizedBox(width: screenWidth*0.675),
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
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                children: [
                  SizedBox(height: screenHeight*0.010),
                  Container(
                    height: 57,
                    width: 398,
                    color: Colors.white,
                    child: Row(
                      children: [
                        SizedBox(width: 20),
                        Image(image: AssetImage('assets/10.png')),
                        SizedBox(width: 20),
                        Text(
                          'Tap Here To View The Map',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight*0.010),
                  Container(
                    height: 97,
                    width: 398,
                    color: Colors.white,
                    child: Row(
                      children: [
                        SizedBox(width: 8),
                        Container(
                          height: 65,
                          width: 175,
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
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'EH1 1AD, Edinburgh',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF0B090A),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: screenWidth*0.0320),
                        Container(
                          height: 65,
                          width: screenWidth*0.4,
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
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'TW6 1EW, LHR',
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: Color(0xFF0B090A),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16,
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
                    height: 57,
                    width: 398,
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
                              fontSize: 16,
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
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight*0.010),
                  Container(
                    color: Colors.white,
                    height: 138,
                    width: 398,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        Text(
                          'Driver Notes',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        Container(
                          height: 70,
                          width: 366,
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
                                  fontSize: 16,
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
                    height: screenHeight*0.146,
                    width: screenWidth*0.92,
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: screenHeight*0.010),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(image: AssetImage('assets/11.png')),
                            SizedBox(width: 5),
                            Text(
                              'Remaining Time',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: Color(0xFF323232),
                                  fontWeight: FontWeight.w500,
                                  fontSize: screenHeight*0.024,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: screenHeight*0.020),
                        SlideCountdownSeparated(
                          slideDirection: SlideDirection.down,

                          decoration: BoxDecoration(
                            color: Color(0xccd48c00),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          duration: Duration(minutes: 60, hours: 12, days: 3),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight*0.010),
                  InkWell(
                    child: Button6(text: 'Start Ride 00:60'),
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

            Padding(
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
                            width: screenWidth*0.15,
                            child: CircleAvatar(
                              radius: 28,
                              backgroundImage: AssetImage('assets/person.png'),
                            ),
                          ),
                          SizedBox(width: screenWidth*0.0410),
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
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 4.5),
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
                                  Icon(Icons.star_border_sharp),
                                  Icon(Icons.star_border_sharp),

                                  SizedBox(width:screenWidth*0.080),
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
                    width: screenWidth*0.9398,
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
                                    fontSize: screenHeight*0.018,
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
                                width:screenWidth*0.42,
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
                                      SizedBox(width: screenWidth*0.040),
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
                              SizedBox(width: screenWidth*0.0412),
                              Container(
                                height: screenHeight*0.044,
                                width:screenWidth*0.42,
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
                                      SizedBox(width: screenWidth*0.040),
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

                  Container(
                    color: Colors.white,
                    height: screenHeight*0.112,
                    width: screenWidth*0.9398,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                                width:screenWidth*0.42,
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
                                      SizedBox(width: screenWidth*0.030),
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
                              SizedBox(width: screenWidth*0.04212),
                              Container(
                                height: screenHeight*0.044,
                                width:screenWidth*0.42,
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

                                      SizedBox(width: screenWidth*0.030),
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
                    height: screenHeight*0.11,
                    width: screenWidth*0.92,
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: screenWidth*0.009),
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
                    height: screenHeight*0.15,
                    width: screenWidth*0.92,
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: screenWidth*0.009),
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
          ],
        ),
      ),
    );
  }
}
