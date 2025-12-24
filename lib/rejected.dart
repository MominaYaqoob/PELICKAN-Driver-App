import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pelickan_driver_app/document.dart';
import 'package:pelickan_driver_app/login_components.dart';

class Rejected extends StatefulWidget {
  const Rejected({super.key});

  @override
  State<Rejected> createState() => _RejectedState();
}

class _RejectedState extends State<Rejected> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Container(
              height: screenHeight*0.4,
              width: screenWidth*0.9430,
              child: Column(
                children: [
                  Text(
                    'Upload a photo of your National ID \nCard.',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF212121),
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight*0.024,
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight*0.020),
                  Text(
                    'Regulations require you to upload a national identity card. Dont worry, your data will stay safe and private.',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xFF212121),
                        fontWeight: FontWeight.w400,
                        fontSize: screenHeight*0.014,
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight*0.020),

                  Container(
                    height: screenHeight*0.200,
                    width: screenWidth*0.9389,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: Color(0xFF222831), width: 3),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(child: Icon(Icons.camera_alt)),
                        Text(
                          'Open Camera & Take Photo',
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: Color(0xFF9E9E9E),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight*0.016,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: screenHeight*0.020),
            Row(
              children: [
                Stack(
                  children: [
                    Container(
                      height: screenHeight*0.088,
                      width: screenWidth*0.22,
                      child: Image(
                        image: AssetImage('assets/Card (1).png'),
                        fit: BoxFit.cover,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Color(0xFFFF0707),
                          width: 1.2,
                        ),
                      ),
                    ),
                    Positioned(top: -10, right: -4, child: Icon(Icons.cancel)),
                  ],
                ),
                SizedBox(width: screenWidth*0.0315),
                Stack(
                  children: [
                    Container(
                      height: screenHeight*0.088,
                      width: screenWidth*0.22,
                      child: Image(
                        image: AssetImage('assets/Card (2).png'),
                        fit: BoxFit.fill,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Color(0xFFFF0707),
                          width: 1.2,
                        ),
                      ),
                    ),
                    Positioned(top: -10, right: -4, child: Icon(Icons.cancel)),
                  ],
                ),
              ],
            ),
            SizedBox(height: screenHeight*0.050),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Document()),
                );
              },
              child: Button6(text: 'Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
