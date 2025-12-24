import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'home_components.dart';

class notifaction extends StatefulWidget {
  const notifaction({super.key});

  @override
  State<notifaction> createState() => _notifactionState();
}

class _notifactionState extends State<notifaction> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          SizedBox(width: screenWidth*0.015),
          Image(image: AssetImage('assets/9.png')),
          SizedBox(width: screenWidth*0.25120),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: ListView(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Notification',
                      style: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFF0B090A),
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    Spacer(),
                    Icon(CupertinoIcons.search, color: Color(0xff323232)),
                  ],
                ),
                SizedBox(height: 15),
                Text(
                  'Today',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: Color(0xFF0B090A),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                ncomponent(image: 'assets/Rectangle 6.png', time: '11:00 AM'),
                SizedBox(height: 10),
                ncomponent(
                  image: 'assets/Rectangle 1 (1).png',
                  time: '12:00 PM',
                ),
                SizedBox(height: 10),
                ncomponent(image: 'assets/487.png', time: '11:00 AM'),
                SizedBox(height: 10),
                ncomponent(image: 'assets/e175.png', time: '1:00 AM'),
                SizedBox(height: 10),
                ncomponent(image: 'assets/Rectangle 6.png', time: '7:00 PM'),
                SizedBox(height: 10),
                Text(
                  'Yesterday',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: Color(0xFF0B090A),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                ncomponent(image: 'assets/487.png', time: '8:00 AM'),
                SizedBox(height: 10),
                ncomponent(
                  image: 'assets/Rectangle 1 (1).png',
                  time: '1:00 PM',
                ),
                SizedBox(height: 10),
                ncomponent(image: 'assets/e175.png', time: '3:00 AM'),
                SizedBox(height: 10),
                ncomponent(image: 'assets/Rectangle 6.png', time: '4:00 AM'),
                SizedBox(height: 10),
                Text(
                  'This Week',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: Color(0xFF0B090A),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                ncomponent(image: 'assets/e175.png', time: '6:00 PM'),
                SizedBox(height: 10),
                ncomponent(
                  image: 'assets/Rectangle 1 (1).png',
                  time: '11:00 AM',
                ),
                SizedBox(height: 10),
                ncomponent(image: 'assets/487.png', time: '11:00 AM'),
                SizedBox(height: 10),
                ncomponent(image: 'assets/487.png', time: '11:00 PM'),
                SizedBox(height: 10),
                ncomponent(image: 'assets/e175.png', time: '11:00 AM'),
                SizedBox(height: 10),
                ncomponent(image: 'assets/487.png', time: '11:00 AM'),
                SizedBox(height: 10),
                ncomponent(image: 'assets/Rectangle 6.png', time: '11:00 AM'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
