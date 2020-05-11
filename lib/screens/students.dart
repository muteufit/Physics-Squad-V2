import 'package:flutter/material.dart';
import 'package:physics_squad/components/card_cu.dart';
import 'package:physics_squad/constans.dart';

class Students extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        title: Text(
          'الطلاب',
          style: textStyleArabic,
        ),
      ),
      body: ListView.builder(
        itemCount: 22,
        itemBuilder: (cxt, i) {
          print(MediaQuery.of(cxt).size.width);
          return CardCU(
            leading: i % 2 == 0
                ? CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Image.asset('assets/girl.png'),
                    radius: MediaQuery.of(cxt).size.width / 16.6,
                  )
                : CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Image.asset('assets/boy.png'),
                    radius: MediaQuery.of(cxt).size.width / 16.6,
                  ),
            mainTitle: 'Lorem Ipsum',
          );
        },
      ),
    );
  }
}
