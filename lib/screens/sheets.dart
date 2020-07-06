import 'package:physics_squad/components/sheet_card.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import 'package:physics_squad/components/time_card.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/check_connection.dart';
import 'package:physics_squad/services/save_local.dart';

class Sheets extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.white.withOpacity(0.95),
      appBar: AppBar(
        title: Text(
          'Sheets',
          style: textStyleArabic(context: context),
        ),
      ),
      body: FutureBuilder(
        future: context.watch<InternetConnectionChecker>().hasConn
            ? getAndStoreData(
                'https://api-department-app.herokuapp.com/sheets',
                'sheet.json',
              )
            : getDataFromJson('sheet.json'),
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
                        'No Sheets',
                        style: textStyleEnglish(context: context),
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
                    return SheetCard(
                      note: reversedData[i]['date'],
                      subTitle: Text(
                        reversedData[i]['todo'],
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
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
