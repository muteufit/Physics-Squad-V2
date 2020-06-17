import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:page_transition/page_transition.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/screens/sheets.dart';
import 'package:physics_squad/screens/students.dart';
import 'package:physics_squad/screens/timetable.dart';

class Home extends StatelessWidget {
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
              style: textStyleArabic,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Physics Department',
          style: textStyleEnglish.copyWith(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            flex: 4,
            child: card(
              iconData: FontAwesomeIcons.pencilRuler,
              color: colorList[0],
              text: 'Sheets',
              context: context,
              screen: Sheets(),
            ),
          ),
          Expanded(
            flex: 4,
            child: Row(
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: card(
                    iconData: FontAwesomeIcons.solidClock,
                    color: colorList[1],
                    text: days[0],
                    context: context,
                    screen: TimeTable(
                      day: 'Sunday',
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: card(
                    iconData: FontAwesomeIcons.solidClock,
                    color: colorList[1],
                    text: days[1],
                    context: context,
                    screen: TimeTable(
                      day: 'Monday',
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: card(
              iconData: FontAwesomeIcons.solidClock,
              color: colorList[1],
              text: days[2],
              context: context,
              screen: TimeTable(
                day: 'Tuesday',
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Row(
              children: <Widget>[
                Expanded(
                  child: card(
                    iconData: FontAwesomeIcons.solidClock,
                    color: colorList[1],
                    text: days[3],
                    context: context,
                    screen: TimeTable(
                      day: 'Wednesday',
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: card(
                    iconData: FontAwesomeIcons.solidClock,
                    color: colorList[1],
                    text: days[4],
                    context: context,
                    screen: TimeTable(
                      day: 'Thursday',
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: card(
              iconData: FontAwesomeIcons.userAlt,
              color: colorList[2],
              text: 'قائمه الاسماء',
              context: context,
              screen: Students(),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              'Muhammed AbdElrhman',
              maxLines: 1,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
                fontFamily: 'Sriracha',
                fontSize: 15.0,
                fontStyle: FontStyle.italic,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
