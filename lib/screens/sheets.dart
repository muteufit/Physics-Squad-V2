import 'package:flutter/material.dart';

import 'package:physics_squad/components/card_cu.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/network.dart';

class Sheets extends StatelessWidget {
  final Networking _networking = Networking();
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
        future: _networking
            .getData('https://api-department-app.herokuapp.com/sheets'),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasData) {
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
