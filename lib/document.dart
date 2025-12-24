import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/rejected.dart';

import 'home_components.dart';

class Document extends StatefulWidget {
  const Document({super.key});

  @override
  State<Document> createState() => _DocumentState();
}

class _DocumentState extends State<Document> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Image(image: AssetImage('assets/9.png')),
          SizedBox(width: screenWidth*0.2320),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: screenHeight*0.060),
            Image(image: AssetImage('assets/d.png')),

            SizedBox(height: screenHeight*0.060),
            Container(
              height: screenHeight*0.23,
              width: screenWidth*0.9398,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Text(
                    'Proof Of Identity',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF212121),
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight*0.024,
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight*0.015),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal:screenWidth*0.009 ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton( style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          fixedSize: Size.square(120),
                          shape: RoundedRectangleBorder(),
                        ),
                          onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (context)=>Rejected())) ;},
                          child: docbox(
                            text2: 'REJECTED',
                            text1: 'Identity Card',
                            color: Color(0xFFF90606),
                          ),
                        ),
                        SizedBox(width: screenWidth*0.008),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            fixedSize: Size.square(115),
                            shape: RoundedRectangleBorder(),
                          ),
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (BuildContext context) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0,
                                  ),
                                  child: Column(
                                    children: [
                                      SizedBox(height: screenHeight*0.005),
                                      Container(
                                        height: screenHeight*0.008,
                                        width: 150,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF222831),
                                          borderRadius: BorderRadius.circular(
                                            100,
                                          ),
                                        ),
                                      ),

                                      SizedBox(height: screenHeight*0.015),
                                      Image(
                                        image: AssetImage('assets/Frame 300.png'),
                                      ),
                                      SizedBox(height: screenHeight*0.010),
                                      Text(
                                        'IMAGES',
                                        style: GoogleFonts.roboto(
                                          textStyle: TextStyle(
                                            color: Color(0xFF0B233E),
                                            fontWeight: FontWeight.w500,
                                            fontSize: screenHeight*0.018,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: screenHeight*0.005),
                                      Row(
                                        children: [
                                          Image(
                                            image: AssetImage(
                                              'assets/Card (1).png',
                                            ),
                                          ),

                                          Image(
                                            image: AssetImage(
                                              'assets/Card (2).png',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: docbox(
                            text2: 'PENDING',
                            text1: 'Passport',
                            color: Color(0xFFF15A24),
                          ),
                        ),
                        SizedBox(width: screenWidth*0.008),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            fixedSize: Size.square(120),
                            shape: RoundedRectangleBorder(),
                          ),
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (BuildContext context) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SizedBox(height: screenHeight*0.005),
                                      Center(
                                        child: Container(
                                          height: screenHeight*0.008,
                                          width: 150,
                                          decoration: BoxDecoration(
                                            color: Color(0xFF222831),
                                            borderRadius: BorderRadius.circular(
                                              100,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: screenHeight*0.015),
                                      Text(
                                        'DRIVING LICENSE',
                                        style: GoogleFonts.roboto(
                                          textStyle: TextStyle(
                                            color: Color(0xFF0B233E),
                                            fontWeight: FontWeight.w500,
                                            fontSize: screenHeight*0.018,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: screenHeight*0.015),
                                      Row(
                                        children: [
                                          Text(
                                            'Name',
                                            style: GoogleFonts.roboto(
                                              textStyle: TextStyle(
                                                color: Color(0xFF0B233E),
                                                fontWeight: FontWeight.w500,
                                                fontSize: screenHeight*0.016,
                                              ),
                                            ),
                                          ),
                                          Spacer(),
                                          Text(
                                            'JHONNY DOE',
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
                                      Divider(thickness: 1.2),
                                      Row(
                                        children: [
                                          Text(
                                            'License Number',
                                            style: GoogleFonts.roboto(
                                              textStyle: TextStyle(
                                                color: Color(0xFF0B233E),
                                                fontWeight: FontWeight.w500,
                                                fontSize: screenHeight*0.016,
                                              ),
                                            ),
                                          ),
                                          Spacer(),
                                          Text(
                                            'EU-120232675',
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
                                      Divider(thickness: 1.2),
                                      Row(
                                        children: [
                                          Text(
                                            'Date Of Issue',
                                            style: GoogleFonts.roboto(
                                              textStyle: TextStyle(
                                                color: Color(0xFF0B233E),
                                                fontWeight: FontWeight.w500,
                                                fontSize: screenHeight*0.016,
                                              ),
                                            ),
                                          ),
                                          Spacer(),
                                          Text(
                                            '09/02/2026',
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
                                      Divider(thickness: 1.2),
                                      Row(
                                        children: [
                                          Text(
                                            'Date of Expiry',
                                            style: GoogleFonts.roboto(
                                              textStyle: TextStyle(
                                                color: Color(0xFF0B233E),
                                                fontWeight: FontWeight.w500,
                                                fontSize: screenHeight*0.016,
                                              ),
                                            ),
                                          ),
                                          Spacer(),
                                          Text(
                                            '09/02/2027',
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
                                      Divider(thickness: 1.2),
                                      Row(
                                        children: [
                                          Text(
                                            'Status',
                                            style: GoogleFonts.roboto(
                                              textStyle: TextStyle(
                                                color: Color(0xFF0B233E),
                                                fontWeight: FontWeight.w500,
                                                fontSize: screenHeight*0.016,
                                              ),
                                            ),
                                          ),
                                          Spacer(),
                                          Text(
                                            'VERIFIED',
                                            style: GoogleFonts.roboto(
                                              textStyle: TextStyle(
                                                color: Color(0xFF097A03),
                                                fontWeight: FontWeight.w500,
                                                fontSize: screenHeight*0.016,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Divider(thickness: 1.2),
                                      SizedBox(height: screenHeight*0.010),
                                      Text(
                                        'IMAGES',
                                        style: GoogleFonts.roboto(
                                          textStyle: TextStyle(
                                            color: Color(0xFF0B233E),
                                            fontWeight: FontWeight.w500,
                                            fontSize: screenHeight*0.018,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: screenHeight*0.005),
                                      Row(
                                        children: [
                                          Image(
                                            image: AssetImage(
                                              'assets/Card (1).png',
                                            ),
                                          ),

                                          Image(
                                            image: AssetImage(
                                              'assets/Card (2).png',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: docbox(
                            text2: 'VERIFIED',
                            text1: 'Driving',
                            color: Color(0xFF097A03),
                          ),
                        ),
                      ],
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
