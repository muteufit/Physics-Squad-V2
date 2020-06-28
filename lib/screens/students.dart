import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:flutter/material.dart';
import 'package:physics_squad/components/gender_leading.dart';

import 'package:physics_squad/components/name_card.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/save_local.dart';

class Students extends StatefulWidget {
  @override
  _StudentsState createState() => _StudentsState();
}

class _StudentsState extends State<Students> {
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
    await Future.delayed(Duration(seconds: 20));
    await listener.cancel();
  }

  @override
  void initState() {
    checkConn();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.95),
      appBar: AppBar(
        title: Text(
          'الطلاب',
          style: textStyleArabic,
        ),
      ),
      body: FutureBuilder(
        future: hasConn
            ? getAndStoreData(
                'https://api.npoint.io/569880a5b55baf199664',
                'student.json',
              )
            : getDataFromJson('student.json'),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasData && snapshot.data != 404) {
              var data = snapshot.data;
              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (ctx, i) {
                  return NameCardCU(
                    mainTitle: data[(i + 1).toString()][0],
                    leading:
                        genderLeading(context, data[(i + 1).toString()][1]),
                  );
                },
              );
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
