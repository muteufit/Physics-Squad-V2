import 'package:flutter/material.dart';

import 'package:physics_squad/components/card_cu.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/network.dart';

class TimeTable extends StatelessWidget {
  final String day;
  int colorIndex = 0;

  TimeTable({this.day});
  final Networking _networking = Networking();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.90),
      appBar: AppBar(
        title: Text(
          'المواعيد',
          style: textStyleArabic,
        ),
      ),
      body: FutureBuilder(
        future:
            _networking.getData('https://api.npoint.io/4bd3ce83666a75a9764e'),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasData) {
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
                    mainTitle: data[time][0],
                  );
                },
              );
            } else {
              return Center(
                child: Icon(
                  Icons.signal_wifi_off,
                  size: MediaQuery.of(ctx).size.width / 16,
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
