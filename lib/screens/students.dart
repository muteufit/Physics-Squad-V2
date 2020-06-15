import 'package:flutter/material.dart';

import 'package:physics_squad/components/card_cu.dart';
import 'package:physics_squad/constans.dart';
import 'package:physics_squad/services/network.dart';

class Students extends StatelessWidget {
  final Networking _networking = Networking();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.90),
      appBar: AppBar(
        title: Text(
          'الطلاب',
          style: textStyleArabic,
        ),
      ),
      body: FutureBuilder(
        future: _networking
            .getData('https://api-department-app.herokuapp.com/students'),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasData) {
              var data = snapshot.data;
              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (ctx, i) {
                  return CardCU(
                    leading: data[i]['gender'] == 'female'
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
                    mainTitle: data[i]['name'],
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
