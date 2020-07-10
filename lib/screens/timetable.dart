import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:physics_squad/components/time_card.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/check_connection.dart';
import 'package:physics_squad/services/save_local.dart';

class TimeTable extends StatelessWidget {
  final String day;
  final LocalJsonDataFile _localJsonDataFile = LocalJsonDataFile();
  TimeTable({this.day});
  int colorIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'المواعيد',
          style: textStyleArabic(context: context),
        ),
      ),
      body: FutureBuilder(
        future: context.watch<InternetConnectionChecker>().hasConn
            ? _localJsonDataFile.getAndStoreData(
                'https://api.npoint.io/4bd3ce83666a75a9764e',
                'timetable.json',
              )
            : _localJsonDataFile.getDataFromJson('timetable.json'),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasData && snapshot.data != 404) {
              if (snapshot.data[day]['times'].length != 0) {
                var data = snapshot.data[day];
                return ListView.builder(
                  itemCount: data['times'].length,
                  itemBuilder: (ctx, i) {
                    colorIndex > 1 ? colorIndex = 0 : colorIndex++;
                    var time = data['times'][i];
                    return TimeTableCard(
                      color: colorList[colorIndex],
                      time: time,
                      place: data[time][1],
                      type: data[time][2],
                      dName: 'Dr: ' + data[time][0],
                    );
                  },
                );
              } else {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/balloon.png',
                        width: MediaQuery.of(ctx).size.width / 2,
                      ),
                      Text(
                        'Empty Day',
                        style: textStyleEnglish(context: context),
                      ),
                    ],
                  ),
                );
              }
            } else {
              return Center(
                child: Image.asset(
                  'assets/no-wifi.png',
                  width: MediaQuery.of(ctx).size.width / 5,
                ),
              );
            }
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
