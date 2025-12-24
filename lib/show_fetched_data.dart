import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'Utils.dart';
import 'login_components.dart';

class ShowFetchedData extends StatefulWidget {
  const ShowFetchedData({super.key});

  @override
  State<ShowFetchedData> createState() => _ShowFetchedDataState();
}

class _ShowFetchedDataState extends State<ShowFetchedData> {

  final auth = FirebaseAuth.instance;

  bool loading = false;
  final titleController = TextEditingController();
  final phonecontroller = TextEditingController();
  final emailController = TextEditingController();
  final lastNameController = TextEditingController();
  final currentUser = FirebaseAuth.instance;
  CollectionReference ref = FirebaseFirestore.instance.collection('user info');

  @override
  void initState() {
    super.initState();
  }

  Future<void> currentuser() async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    FirebaseFirestore.instance
        .collection('user info')
        .where(uid, isEqualTo: currentuser);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    print('user id ${currentUser.currentUser!.uid}');
    return Scaffold(
      appBar: AppBar(title: const Text('Retrieved Data From Firestore')),
      body: Column(
        children: [
          Row(
            children: [
              Text(
                'Edit Profile',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: Color(0xFF0B233E),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.018,
                  ),
                ),
              ),
              Spacer(),
              Image(image: AssetImage('assets/16.png')),
            ],
          ),
          SizedBox(height: screenHeight * 0.015),
          Stack(
            children: [
              Container(
                height: screenHeight * 0.120,
                width: screenWidth * 0.236,
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/person.png'),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0.6,
                child: Container(
                  height: screenHeight * 0.024,
                  width: screenWidth * 0.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image(image: AssetImage('assets/17.png')),
                ),
              ),
            ],
          ),

          SizedBox(height: screenHeight * 0.010),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('user info')
                .where('uid', isEqualTo:  FirebaseAuth.instance.currentUser!.uid)
                .snapshots(),

            builder:
                (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                  debugPrint(
                    '############# length ${snapshot.data?.docs.length ??0}',
                  );
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  }
                  if (snapshot.data!.docs.isEmpty) {
                    return const Text('No data found.');
                  }
                  if (snapshot.hasData) {
                    return  Expanded(
                      child: ListView.builder(
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (context, index) {
                          var document = snapshot.data!.docs[index];
                          var data = document.data() as Map<String, dynamic>;
                          String id = document.id;

                          return ListTile(
                            onLongPress: () {
                              ref
                                  .doc(id)
                                  .delete()
                                  .then((value) {
                                Utils().toastMessage('Deleted successfully');
                              })
                                  .onError((error, stackTrace) {
                                Utils().toastMessage(error.toString());
                              });
                            },
                            onTap: () {
                              showMyDialog(
                                context,
                                id,
                                data['first name'] ?? '',
                                data['last name'] ?? '',
                                data['email'] ?? '',
                                data['phone number'] ?? '',
                              );
                            },
                            title: Text(
                              data['first name']?.toString() ?? 'N/A',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.green,
                              ),
                            ),
                            subtitle: Text(
                              data['phone number']?.toString() ?? 'N/A',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.green,
                              ),
                            ),
                            trailing: Text(
                              data['email']?.toString() ?? 'N/A',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.blueGrey,
                              ),
                            ),
                            leading: Text(
                              data['first name']?.toString() ?? 'N/A',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.pinkAccent,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
return CircularProgressIndicator();


                },
          ),
          SizedBox(height: screenHeight * 0.010),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: screenHeight * 0.044,
                width: screenWidth * 0.4,
                decoration: BoxDecoration(
                  color: Color(0xFF0B233E),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.male_outlined, color: Colors.white),
                      Text(
                        'Male',
                        style: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFFFFFFFF),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.018,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: screenWidth * 0.06),
              Container(
                height: screenHeight * 0.044,
                width: screenWidth * 0.4,
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xFFA6A6A6)),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.female_outlined,
                        color: Color(0xFF0B090A),
                      ),
                      Text(
                        'Female',
                        style: GoogleFonts.roboto(
                          textStyle: TextStyle(
                            color: Color(0xFF0B090A),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.018,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: screenHeight * 0.050),
          Button6(text: 'Update Profile'),
          SizedBox(height: screenHeight * 0.090),
        ],
      ),
    );
  }

  Future<void> showMyDialog(
    BuildContext context,
    String docId,
    String currentTitle,
    String currentLastName,
    String currentEmail,
    String currentphonenumber,
  ) async {
    final titleController = TextEditingController(text: currentTitle);
    final lastNameController = TextEditingController(text: currentLastName);
    final emailController = TextEditingController(text: currentEmail);
    final phonecontroller = TextEditingController(text: currentphonenumber);
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey,
          title: const Text('Update'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: InputDecoration(labelText: 'first name'),
                ),
                TextFormField(
                  controller: lastNameController,
                  decoration: InputDecoration(labelText: 'Last Name'),
                ),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                ref
                    .doc(docId)
                    .update({
                      'title': titleController.text,
                      'last name': lastNameController.text,
                      'email': emailController.text,
                      'phone number': phonecontroller.text,
                    })
                    .then((value) {
                      Utils().toastMessage('Updated successfully');
                      Navigator.pop(context);
                    })
                    .onError((error, stackTrace) {
                      Utils().toastMessage(error.toString());
                    });
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }
}
