import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:flutter/material.dart';

import 'package:physics_squad/components/card_cu.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/network.dart';
import 'package:physics_squad/services/save_local.dart';

class TimeTable extends StatefulWidget {
  final String day;

  TimeTable({this.day});

  @override
  _TimeTableState createState() => _TimeTableState();
}

class _TimeTableState extends State<TimeTable> {
  int colorIndex = 0;

  final Networking _networking = Networking();
  bool hasConn = false;
  checkConn() async {
    var listener = DataConnectionChecker().onStatusChange.listen((status) {
      switch (status) {
        case DataConnectionStatus.connected:
          //print('Data connection is available.');
          setState(() => hasConn = true);
          break;

        case DataConnectionStatus.disconnected:
          //print('You are disconnected from the internet.');
          break;
      }
    });

    // close listener after 30 seconds, so the program doesn't run forever
    await Future.delayed(Duration(seconds: 30));
    await listener.cancel();
  }

  getAndStoreData() async {
    var contentStudent =
        await _networking.getData('https://api.npoint.io/4bd3ce83666a75a9764e');
    setDatatoJson(contentStudent, 'timetable.json');
    return contentStudent;
  }

  @override
  void initState() {
    checkConn();
    super.initState();
  }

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
        future: hasConn ? getAndStoreData() : getDataFromJson('timetable.json'),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasData && snapshot.data != 404) {
              if (snapshot.data[widget.day]['times'].length != 0) {
                var data = snapshot.data[widget.day];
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
