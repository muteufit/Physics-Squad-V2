import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:flutter/material.dart';

import 'package:physics_squad/components/name_card.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/save_local.dart';
import 'package:physics_squad/services/network.dart';

class Students extends StatefulWidget {
  @override
  _StudentsState createState() => _StudentsState();
}

class _StudentsState extends State<Students> {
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
    await Future.delayed(Duration(seconds: 20));
    await listener.cancel();
  }

  getAndStoreData() async {
    var contentStudent =
        await _networking.getData('https://api.npoint.io/569880a5b55baf199664');
    //print(contentStudent);
    if (contentStudent == 'error') {
      var data = await getDataFromJson('student.json');
      return data;
    }
    setDatatoJson(contentStudent, 'student.json');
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
      backgroundColor: Colors.white.withOpacity(0.95),
      appBar: AppBar(
        title: Text(
          'الطلاب',
          style: textStyleArabic,
        ),
      ),
      body: FutureBuilder(
        future: hasConn ? getAndStoreData() : getDataFromJson('student.json'),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasData && snapshot.data != 404) {
              var data = snapshot.data;
              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (ctx, i) {
                  return NameCardCU(
                    mainTitle: data[(i + 1).toString()][0],
                    leading: data[(i + 1).toString()][1] == 'female'
                        ? CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Image.asset('assets/girl.png'),
                            radius: MediaQuery.of(ctx).size.width / 16.6,
                          )
                        : CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Image.asset('assets/boy.png'),
                            radius: MediaQuery.of(ctx).size.width / 16.6,
                          ),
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
