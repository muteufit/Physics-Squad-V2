import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:physics_squad/components/card_home_cu.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/screens/sheets.dart';
import 'package:physics_squad/screens/students.dart';
import 'package:physics_squad/screens/timetable.dart';
import 'package:physics_squad/services/check_connection.dart';
import 'package:physics_squad/services/check_update.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool kill = false;
  bool isLight;
  @override
  void initState() {
    super.initState();
    var brightness = SchedulerBinding.instance.window.platformBrightness;
    setState(() {
      isLight = brightness == Brightness.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (kill) {
      context.read<InternetConnectionChecker>().destroyStream();
    }
    checkUpdate(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Physics Department',
          style: isLight
              ? textStyleEnglish.copyWith(color: Colors.black)
              : textStyleEnglish,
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
                //color: Colors.black54,
                fontFamily: 'Sriracha',
                fontSize: 20.0,
                fontStyle: FontStyle.italic,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    setState(() {
      kill = true;
    });
    super.dispose();
  }
}
