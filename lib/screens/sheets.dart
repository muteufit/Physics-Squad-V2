import 'package:physics_squad/components/sheet_card.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/check_connection.dart';
import 'package:physics_squad/services/save_local.dart';

class Sheets extends StatelessWidget {
  final LocalJsonDataFile _localJsonDataFile = LocalJsonDataFile();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sheets',
          style: textStyleArabic(context: context),
        ),
      ),
      body: FutureBuilder(
        future: context.watch<InternetConnectionChecker>().hasConn
            ? _localJsonDataFile.getAndStoreData(
                'https://api-department-app.herokuapp.com/sheets',
                'sheet.json',
              )
            : _localJsonDataFile.getDataFromJson('sheet.json'),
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
                      day: reversedData[i]['date'],
                      todo: Text(
                        reversedData[i]['todo'],
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Sriracha',
                        ),
                      ),
                      id: reversedData[i]['id'].toString(),
                      dName: 'Dr: ' + reversedData[i]['dname'],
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
