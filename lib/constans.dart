import 'package:flutter/material.dart';

const List<String> days = [
  'الاحد',
  'الاثنين',
  'الثلاثاء',
  'الاربعاء',
  'الخميس',
];

TextStyle textStyleEnglish = TextStyle(
  fontFamily: 'Sriracha',
  fontSize: 20.0,
  fontWeight: FontWeight.bold,
  height: 2.0,
  letterSpacing: 0.5,
  color: Colors.white,
);
TextStyle textStyleArabic = TextStyle(
  fontFamily: 'Sriracha',
  fontSize: 20.0,
  fontWeight: FontWeight.bold,
  height: 2.0,
  color: Colors.white,
);

IconThemeData iconTD = IconThemeData(color: Colors.black);

List<Color> colorList = [
  Color(0xff27B3AE),
  Color(0xffEE786D),
  Color(0xff6F7CF0),
];
int colorListIndex = 0;
