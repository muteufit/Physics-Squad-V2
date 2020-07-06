import 'package:flutter/material.dart';

const List<String> days = [
  'الاحد',
  'الاثنين',
  'الثلاثاء',
  'الاربعاء',
  'الخميس',
];

ThemeData darkThemeData = ThemeData(
  brightness: Brightness.dark,
  appBarTheme: AppBarTheme(
    elevation: 0,
    color: Colors.blueGrey,
  ),
  backgroundColor: Colors.black.withOpacity(0.95),
  cardColor: Colors.black,
  textTheme: TextTheme().apply(
    bodyColor: Colors.white,
    displayColor: Colors.white,
  ),
);

ThemeData lightThemeData = ThemeData(
  brightness: Brightness.light,
  appBarTheme: AppBarTheme(
    elevation: 0,
    color: Color(0xff3498db),
  ),
  backgroundColor: Colors.white.withOpacity(0.95),
  cardColor: Colors.white,
  textTheme: TextTheme().apply(
    bodyColor: Colors.black,
    displayColor: Colors.black,
  ),
);

TextStyle textStyleEnglish({@required BuildContext context, Color color}) =>
    TextStyle(
      fontFamily: 'Sriracha',
      fontSize: MediaQuery.of(context).size.width / 20,
      fontWeight: FontWeight.bold,
      height: 2.0,
      letterSpacing: 0.8,
      color: color,
    );
TextStyle textStyleArabic({BuildContext context, Color color}) => TextStyle(
      fontFamily: 'Sriracha',
      fontSize: 20.0,
      fontWeight: FontWeight.bold,
      height: 2.0,
      color: color,
    );

IconThemeData iconTD = IconThemeData(color: Colors.black);

List<Color> colorList = [
  Color(0xff27B3AE),
  Color(0xffEE786D),
  Color(0xff6F7CF0),
];
int colorListIndex = 0;
