import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreference extends StatefulWidget {
  const SharedPreference({super.key});

  @override
  State<SharedPreference> createState() => _SharedPreferenceState();
}

class _SharedPreferenceState extends State<SharedPreference> {
  // var name='';
  void initState() {
    super.initState();
    // showsp();
  }

  // void showsp()async{
  //   SharedPreferences sp = await SharedPreferences.getInstance();
  //   // name=sp.getString('name')??'';
  //   setState(() {
  //
  //   });
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          SharedPreferences sp = await SharedPreferences.getInstance();
          sp.setString('name', 'mahii');
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(backgroundColor: Colors.teal),
      body: FutureBuilder(
        future: SharedPreferences.getInstance(),
        builder: (context, AsyncSnapshot<SharedPreferences> snapshot) {
          return Center(
            child: Text(snapshot.data!.getString('name').toString()),
          );
        },
        // body: Column(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   crossAxisAlignment: CrossAxisAlignment.center,
        //   children: [
        //     Center(child: Text(name.toString())),
        //   ],
      ),
    );
  }
}
