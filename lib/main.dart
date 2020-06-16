import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:physics_squad/services/network.dart';
import 'package:physics_squad/services/save_local.dart';
import 'package:splashscreen/splashscreen.dart';

void main() async {
  runApp(MyApp());
  storeDataLocal();
}

storeDataLocal() async {
  if (await DataConnectionChecker().hasConnection) {
    Networking _networking = Networking();
    var content =
        await _networking.getData('https://api.npoint.io/4bd3ce83666a75a9764e');
    setDatatoJson(content);
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          color: Color(0xff3498db),
          elevation: 0,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(
        seconds: 2,
        navigateAfterSeconds: Home(),
        title: Text(
          'Physics Squad',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20.0,
          ),
        ),
        image: Image.asset('assets/logo.png'),
        backgroundColor: Colors.white,
        loadingText: Text('Loading...'),
        styleTextUnderTheLoader: TextStyle(),
        photoSize: 100.0,
        loaderColor: colorList[1],
      ),
    );
  }
}
