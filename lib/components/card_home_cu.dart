import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:page_transition/page_transition.dart';
import 'package:physics_squad/constans.dart';

Widget card(
    {IconData iconData,
    Color color,
    String text,
    Widget screen,
    BuildContext context}) {
  return GestureDetector(
    child: Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          FaIcon(
            iconData,
            color: Colors.white,
            size: MediaQuery.of(context).size.width / 13,
          ),
          Text(
            text,
            style: textStyleArabic(context: context, color: Colors.white),
          ),
        ],
      ),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.black38,
          blurRadius: 5.0,
        ),
      ], color: color, borderRadius: BorderRadius.circular(10)),
    ),
    onTap: () {
      Navigator.push(
        context,
        PageTransition(
          type: PageTransitionType.rightToLeft,
          child: screen,
        ),
      );
    },
  );
}
