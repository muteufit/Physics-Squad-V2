import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:physics_squad/components/card_cu.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/check_connection.dart';
import 'package:physics_squad/services/save_local.dart';

class TimeTable extends StatelessWidget {
  final String day;

  TimeTable({this.day});
  int colorIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.97),
      appBar: AppBar(
        title: Text(
          'المواعيد',
          style: textStyleArabic,
        ),
      ),
      body: FutureBuilder(
        future: context.watch<InternetConnectionChecker>().hasConn
            ? getAndStoreData(
                'https://api.npoint.io/4bd3ce83666a75a9764e',
                'timetable.json',
              )
            : getDataFromJson('timetable.json'),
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
                    return CardCU(
                      timetable: true,
                      color: colorList[colorIndex],
                      note: time,
                      subTitle: Text(
                        data[time][1] + '/' + data[time][2],
                        style: TextStyle(color: Colors.white),
                      ),
                      mainTitle: 'Dr: ' + data[time][0],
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
                        style: textStyleEnglish.copyWith(color: Colors.black),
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
