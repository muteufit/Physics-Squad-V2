import 'package:flutter/material.dart';

import 'package:physics_squad/components/card_cu.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/network.dart';
import 'package:physics_squad/services/save_local.dart';

class TimeTable extends StatelessWidget {
  final String day;
  int colorIndex = 0;

  TimeTable({this.day});
  final Networking _networking = Networking();

  @override
  Widget build(BuildContext context) {
    getDataFromJson();
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.97),
      appBar: AppBar(
        title: Text(
          'المواعيد',
          style: textStyleArabic,
        ),
      ),
      body: FutureBuilder(
        future: getDataFromJson(),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasData && snapshot.data != 404) {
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
