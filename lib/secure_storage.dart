import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
class SecureStorage extends StatefulWidget {
  const SecureStorage({super.key});

  @override
  State<SecureStorage> createState() => _SecureStorageState();
}

class _SecureStorageState extends State<SecureStorage> {
  final TextEditingController data=TextEditingController();
  void initState() {
    super.initState();
    // showsp();
  }
void dispose(){
    super.dispose();
}
  final FlutterSecureStorage storage=FlutterSecureStorage();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('store secure data in flutter')),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: data,
              decoration: InputDecoration(
                hint: Text('enter data to store')
              ),
            ),
            SizedBox(
              height: 20,
            ),
            TextButton(onPressed: (){

              FlutterSecureStorage storage=FlutterSecureStorage();
              storage.write(key: 'name', value: data.text);
            setState(() {});

            }, child: Text('store value')),
            SizedBox(
              height: 20,
            ),
            TextButton(onPressed: () async {

            String value=await storage.read(key: 'name')??'nodatafound';
            print('$value');

            }, child: Text('read value')),
            SizedBox(
              height: 20,
            ),
            TextButton(onPressed: () async {

              await storage.delete(key: 'name');
            }, child: Text('delete value'))
          ],
        ),
      ),
    );
  }
}
