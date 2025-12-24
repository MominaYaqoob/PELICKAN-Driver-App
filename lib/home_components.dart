import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/viewjobdetails.dart';

class box extends StatelessWidget {
  final String text1;
  final String text2;
  final String image;
  final Color color;
  const box({
    super.key,
    required this.text1,
    required this.text2,
    required this.image,
    required this.color,
  });
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.076,
      width: screenWidth*0.459,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 20.0, vertical: screenHeight*0.018),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  text1,
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF0B233E),
                      fontWeight: FontWeight.w700,
                      fontSize: screenHeight*0.014,
                    ),
                  ),
                ),
                Text(
                  text2,
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      color: Color(0xFF545454),
                      fontWeight: FontWeight.w700,
                      fontSize: screenHeight*0.014,
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            Image(image: AssetImage(image)),
          ],
        ),
      ),
    );
  }
}

class Box extends StatelessWidget {
  const Box({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.310,
      width: screenWidth*3.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),

      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth*0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: screenHeight*0.010),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: screenHeight*0.056,
                  width: screenWidth*0.1,

                  child: CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage('assets/person.png'),
                  ),
                ),
                SizedBox(width: screenWidth*0.04),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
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
                        SizedBox(width: screenWidth*0.290),
                        Text(
                          '£ 45.55',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF222831),
                              fontWeight: FontWeight.w700,
                              fontSize: screenHeight*0.018,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight*0.005),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '15 Jul’24 at 16:40',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight*0.016,
                            ),
                          ),
                        ),
                        SizedBox(width: screenWidth*0.220),
                        Image(image: AssetImage('assets/job.png')),
                        SizedBox(width: screenWidth*0.009),
                        Text(
                          '1.3 Miles',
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
                  ],
                ),
              ],
            ),
            SizedBox(height: screenHeight*0.010),
            Divider(thickness: 2),
            SizedBox(height: screenHeight*0.010),
            Row(
              children: [
                Container(
                  height: screenHeight*0.07,
                  width: screenWidth*0.42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xFFA6A6A6), width: 2),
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
                SizedBox(width: screenWidth*0.0350),
                Container(
                  height: screenHeight*0.07,
                  width: screenWidth*0.42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xFFA6A6A6), width: 2),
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
                        SizedBox(height: screenHeight*0.006),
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
            SizedBox(height: screenHeight*0.015),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Viewjobdetails()),
                );
              },

              child: Container(
                height: screenHeight*0.038,
                width: screenWidth*3.9,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                    color: Color(0xabf2f2f3)
                ),
                child: Center(
                  child: Text(
                    'VIEW JOB DETAILS',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF222831),
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight*0.014,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight*0.015),
            Row(
              children: [
                Container(
                  height: screenHeight*0.045,
                  width: screenWidth*0.39,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xff222831)),
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: Center(
                    child: Text(
                      'Reject Ride',
                      style: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFF222831),
                          fontWeight: FontWeight.w500,
                          fontSize: screenHeight*0.014,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: screenWidth*0.06),
                Container(
                  height: screenHeight*0.044,
                  width: screenWidth*0.4,
                  decoration: BoxDecoration(
                    color: Color(0xff222831),
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: Center(
                    child: Text(
                      'Start Ride 00:60',
                      style: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontWeight: FontWeight.w500,
                          fontSize: screenHeight*0.014,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Box1 extends StatelessWidget {
  const Box1({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.310,
      width: screenWidth*3.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),

      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth*0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: screenHeight*0.010),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: screenHeight*0.056,
                  width: screenWidth*0.13,

                  child: CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage('assets/person.png'),
                  ),
                ),
                SizedBox(width: screenWidth*0.04),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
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
                        SizedBox(width: screenWidth*0.290),
                        Text(
                          '£ 45.55',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF222831),
                              fontWeight: FontWeight.w700,
                              fontSize: screenHeight*0.018,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight*0.005),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '15 Jul’24 at 16:40',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF323232),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight*0.016,
                            ),
                          ),
                        ),
                        SizedBox(width: screenWidth*0.220),
                        Image(image: AssetImage('assets/job.png')),
                        SizedBox(width: screenWidth*0.009),
                        Text(
                          '1.3 Miles',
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
                  ],
                ),
              ],
            ),
            SizedBox(height: screenHeight*0.010),
            Divider(thickness: 2),
            SizedBox(height: screenHeight*0.010),
            Row(
              children: [
                Container(
                  height: screenHeight*0.07,
                  width: screenWidth*0.434,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xFFA6A6A6), width: 2),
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
                SizedBox(width: screenWidth*0.050),
                Container(
                  height: screenHeight*0.07,
                  width: screenWidth*0.434,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xFFA6A6A6), width: 2),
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
                        SizedBox(height: 5),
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
            SizedBox(height: screenHeight*0.015),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Viewjobdetails()),
                );
              },

              child: Container(
                height: screenHeight*0.038,
                width: screenWidth*3.66,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xabf2f2f3)
                ),
                child: Center(
                  child: Text(
                    'VIEW JOB DETAILS',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF222831),
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight*0.014,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight*0.0168),
            Row(
              children: [
                Container(
                  height: screenHeight*0.045,
                  width: screenWidth*0.43,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xff222831)),
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: Center(
                    child: Text(
                      'Decline',
                      style: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFF222831),
                          fontWeight: FontWeight.w500,
                          fontSize: screenHeight*0.014,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: screenWidth*0.06),
                Container(
                  height: screenHeight*0.045,
                  width: screenWidth*0.43,
                  decoration: BoxDecoration(
                    color: Color(0xff222831),
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: Center(
                    child: Text(
                      'Accept ',
                      style: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontWeight: FontWeight.w500,
                          fontSize: screenHeight*0.014,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Box2 extends StatelessWidget {
  const Box2({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.310,
      width: screenWidth*3.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: screenHeight*0.010),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: screenHeight*0.056,
                width: screenWidth*0.1,

                child: CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage('assets/person.png'),
                ),
              ),
              SizedBox(width: screenWidth*0.0310),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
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
                      SizedBox(width: screenWidth*0.3110),
                      Text(
                        '£ 45.55',
                        style: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFF222831),
                            fontWeight: FontWeight.w700,
                            fontSize: screenHeight*0.018,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight*0.005),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        '15 Jul’24 at 16:40',
                        style: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFF323232),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight*0.016,
                          ),
                        ),
                      ),
                      SizedBox(width: screenWidth*0.24),
                      Image(image: AssetImage('assets/job.png')),
                      SizedBox(width: screenWidth*0.009),
                      Text(
                        '1.3 Miles',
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
                ],
              ),
            ],
          ),
          SizedBox(height: screenHeight*0.010),
          Divider(thickness: 2),
          SizedBox(height: screenHeight*0.010),
          Row(
            children: [
              Container(
                height: screenHeight*0.065,
                width: screenWidth*0.43,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Color(0xFFF8F9F9),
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
              SizedBox(width: 20),
              Container(
                height: screenHeight*0.065,
                width: screenWidth*0.43,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Color(0xFFF8F9F9),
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
          SizedBox(height: screenHeight*0.025),
          Container(
            height: screenHeight*0.040,
            width: screenWidth*0.9366,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0xFFA6A6A6)),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '3.0',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF323232),
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight*0.016,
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
        ],
      ),
    );
  }
}

class docbox extends StatelessWidget {
  final String text1;
  final String text2;
  final Color color;
  const docbox({
    super.key,
    required this.text2,
    required this.text1,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.138,
      width: 122,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(image: AssetImage('assets/doc2.png')),
          SizedBox(height: screenHeight*0.010),
          Text(
            text1,
            style: GoogleFonts.roboto(
              textStyle: TextStyle(
                color: Color(0xFF0B233E),
                fontWeight: FontWeight.w700,
                fontSize: screenHeight*0.014,
              ),
            ),
          ),
          SizedBox(height: screenHeight*0.003),
          Text(
            text2,
            style: GoogleFonts.roboto(
              textStyle: TextStyle(
                color: color,
                fontWeight: FontWeight.w500,
                fontSize: screenHeight*0.012,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ncomponent extends StatelessWidget {
  final String image;
  final String time;
  const ncomponent({super.key, required this.image, required this.time});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.048,
      width: screenWidth*0.9390,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: screenHeight*0.056,
            width: 57,

            child: CircleAvatar(radius: 28, backgroundImage: AssetImage(image)),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'You received a payment of',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF0B090A),
                        fontWeight: FontWeight.w400,
                        fontSize: screenHeight*0.014,
                      ),
                    ),
                  ),

                  Text(
                    ' 780.1 ',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF0B090A),
                        fontWeight: FontWeight.w700,
                        fontSize: screenHeight*0.014,
                      ),
                    ),
                  ),
                  Text(
                    'from ',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF0B090A),
                        fontSize: screenHeight*0.014,
                      ),
                    ),
                  ),
                  Text(
                    ' GAT',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF0B090A),
                        fontWeight: FontWeight.w700,
                        fontSize: screenHeight*0.014,
                      ),
                    ),
                  ),
                ],
              ),

              Text(
                time,
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF0B090A),
                    fontWeight: FontWeight.w400,
                    fontSize: screenHeight*0.014,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
