import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:physics_squad/components/gender_leading.dart';

import 'package:physics_squad/components/name_card.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/check_connection.dart';
import 'package:physics_squad/services/save_local.dart';

class Students extends StatelessWidget {
  final LocalJsonDataFile _localJsonDataFile = LocalJsonDataFile();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الطلاب',
          style: textStyleArabic(context: context),
        ),
      ),
      body: FutureBuilder(
        future: context.watch<InternetConnectionChecker>().hasConn
            ? _localJsonDataFile.getAndStoreData(
                'https://api.npoint.io/569880a5b55baf199664',
                'student.json',
              )
            : _localJsonDataFile.getDataFromJson('student.json'),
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
