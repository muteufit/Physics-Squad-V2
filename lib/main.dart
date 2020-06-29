import 'package:physics_squad/constans.dart';
import 'package:physics_squad/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:physics_squad/services/check_connection.dart';
import 'package:provider/provider.dart';
import 'package:splashscreen/splashscreen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => InternetConnectionChecker(),
        )
      ],
      child: MyApp(),
    ),
  );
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
        seconds: 1,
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
