import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:flutter/material.dart';

import 'package:physics_squad/components/card_cu.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/network.dart';
import 'package:physics_squad/services/save_local.dart';

class Sheets extends StatefulWidget {
  @override
  _SheetsState createState() => _SheetsState();
}

class _SheetsState extends State<Sheets> {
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
    var contentStudent = await _networking
        .getData('https://api-department-app.herokuapp.com/sheets');
    if (contentStudent == 'error') {
      var data = await getDataFromJson('sheet.json');
      return data;
    }
    setDatatoJson(contentStudent, 'sheet.json');
    return contentStudent;
  }

  @override
  void initState() {
    super.initState();
    checkConn();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.95),
      appBar: AppBar(
        title: Text(
          'Sheets',
          style: textStyleArabic,
        ),
      ),
      body: FutureBuilder(
        future: hasConn ? getAndStoreData() : getDataFromJson('sheet.json'),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if ((snapshot.hasData && snapshot.data != 404) &&
                snapshot.data != 'error') {
              if (snapshot.data == 'their\'s no sheets') {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/balloon.png',
                        width: MediaQuery.of(ctx).size.width / 2,
                      ),
                      Text(
                        'Zero Sheets',
                        style: textStyleEnglish.copyWith(color: Colors.black),
                      ),
                    ],
                  ),
                );
              } else {
                var data = snapshot.data;
                var reversedData = List.from(data.reversed);
                return ListView.builder(
                  itemCount: reversedData.length,
                  itemBuilder: (cxt, i) {
                    return CardCU(
                      note: reversedData[i]['date'],
                      subTitle: Text(reversedData[i]['todo']),
                      trailing: Text(reversedData[i]['id'].toString()),
                      leading: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Image.asset('assets/sheet.png'),
                        radius: MediaQuery.of(cxt).size.width / 16.6,
                      ),
                      mainTitle: 'Dr: ' + reversedData[i]['dname'],
                    );
                  },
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
