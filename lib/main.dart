import 'package:physics_squad/constans.dart';
import 'package:physics_squad/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:physics_squad/services/check_connection.dart';
import 'package:physics_squad/services/dark_mode.dart';
import 'package:provider/provider.dart';
import 'package:splashscreen/splashscreen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => InternetConnectionChecker(),
        ),
        ChangeNotifierProvider(
          create: (_) => DarkMode(),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //darkTheme: darkThemeData,
      theme: context.watch<DarkMode>().isDark ? darkThemeData : lightThemeData,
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
