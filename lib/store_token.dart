import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart';
import 'package:pelickan_driver_app/register.dart';

import 'forget password.dart';
import 'home_page.dart';
import 'login_components.dart';
class StoreToken extends StatefulWidget {
  const StoreToken({super.key});

  @override
  State<StoreToken> createState() => _StoreTokenState();
}

class _StoreTokenState extends State<StoreToken> {
  var user='';
  bool loading = false;
  // final _formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  void signin(String email, String password) async {
    try {
      Response response = await post(
        Uri.parse('https://dummyjson.com/auth/login'),
        body: {'username': email, 'password': password},
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        FlutterSecureStorage storage=FlutterSecureStorage();
        storage.write(key: 'accessToken', value: data['accessToken']);
        setState(() {});

        String value=await storage.read(key: 'accessToken')??'nodatafound';
        print('$value');
        setState(() {});
        print(data['username']);
        print('login sucessful');
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) =>HomePage()),//HomePage
        );
      } else {
        print('failed');
      }
    } catch (e) {
      print(e.toString());
    }
  }
  void initState(){
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.120),
              Container1(
                text1: 'Driver Login',
                text2: 'Login with one of the following options.',
              ),
              SizedBox(height: screenHeight * 0.018),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Form(
                    //   key: _formKey,
                    //   child:
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'email',
                          style: GoogleFonts.roboto(
                            textStyle: GoogleFonts.roboto(
                              textStyle: TextStyle(
                                color: Color(0xFF0B090A),
                                fontWeight: FontWeight.w500,
                                fontSize: screenHeight * 0.016,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.010),
                        TextFormField(
                          controller: usernameController,
                          decoration: InputDecoration(
                            hintText: 'driver',
                            hintStyle: GoogleFonts.roboto(
                              textStyle: TextStyle(
                                color: Color(0xFFDBDBDB),
                                fontWeight: FontWeight.w700,
                                fontSize: screenHeight * 0.016,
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
                    // ),
                    SizedBox(height: screenHeight * 0.016),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Password',
                          style: GoogleFonts.roboto(
                            textStyle: GoogleFonts.roboto(
                              textStyle: TextStyle(
                                color: Color(0xFF0B090A),
                                fontWeight: FontWeight.w500,
                                fontSize: screenHeight * 0.016,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.010),
                        TextFormField(
                          controller: passwordController,
                          // obscureText: _isObscured,
                          decoration: InputDecoration(
                            hintText: '******',
                            hintStyle: GoogleFonts.roboto(
                              textStyle: TextStyle(
                                color: Color(0xFFDBDBDB),
                                fontWeight: FontWeight.w700,
                                fontSize: screenHeight * 0.016,
                              ),
                            ),
                            // suffixIcon: IconButton(
                            //   onPressed: () {
                            //     setState(() {
                            //       _isObscured = !_isObscured;
                            //     });
                            //   },
                            //   icon: _isObscured
                            //       ? Icon(
                            //           Icons.visibility_off_outlined,
                            //           color: Color(0xFFA6A6A6),
                            //           size: 30,
                            //         )
                            //       : Icon(
                            //           Icons.remove_red_eye_outlined,
                            //           color: Color(0xFFA6A6A6),
                            //           size: 30,
                            //         ),
                            // ),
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
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.021),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Forgetpassword()),
                  );
                },
                child: Row(
                  children: [
                    Spacer(),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.03,
                      ),
                      child: Text(
                        'Forgot Password?',
                        style: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Color(0xFF0B090A),
                            decorationStyle: TextDecorationStyle.solid,
                            decorationThickness: 2,
                            color: Color(0xFF0B090A),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.020),
              InkWell(
                child: Container(
                  height: screenHeight * 0.044,
                  width: screenWidth * 0.9398,
                  decoration: BoxDecoration(
                    color: Color(0xFF222831),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: loading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                      'Login',
                      style: GoogleFonts.roboto(
                        textStyle: TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontWeight: FontWeight.w500,
                          fontSize: screenHeight * 0.016,
                        ),
                      ),
                    ),
                  ),
                ),
                onTap: () {
                  // if (_formKey.currentState!.validate()) {
                  signin(
                    usernameController.text.toString(),
                    passwordController.text.toString(),
                  );
                  //  }
                },

              ),
              SizedBox(height: screenHeight * 0.020),
              Text(
                'D`ont have an account?',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF0B090A),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.016,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.020),
              InkWell(
                child: Button2(text: 'Register'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Register()),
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
