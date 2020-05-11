import 'package:flutter/material.dart';
import 'package:physics_squad/components/card_cu.dart';
import 'package:physics_squad/constans.dart';

class Sheets extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        title: Text(
          'المهام',
          style: textStyleArabic,
        ),
      ),
      body: ListView.builder(
        itemCount: 22,
        itemBuilder: (cxt, i) {
          return CardCU(
            note: '22/7/2020',
            subTitle: Text(
                'Lorem Ipsum Emet Hide Lorem Lorem Ipsum Emet Hide Lorem Lorem Ipsum Emet Hide Lorem Lorem Ipsum Emet Hide Lorem Lorem Ipsum Emet Hide Lorem Lorem Ipsum Emet Hide Lorem '),
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Image.asset('assets/sheet.png'),
              radius: MediaQuery.of(cxt).size.width / 16.6,
            ),
            mainTitle: 'Lorem Ipsum',
          );
        },
      ),
    );
  }
}
