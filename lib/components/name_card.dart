import 'package:flutter/material.dart';
import 'package:physics_squad/constans.dart';

class NameCardCU extends StatelessWidget {
  final String mainTitle;
  final Widget leading;

  const NameCardCU({
    this.mainTitle,
    this.leading,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: ListTile(
          leading: leading,
          title: Text(
            mainTitle,
            style: textStyleEnglish(context: context),
          ),
        ),
      ),
      //color: Colors.white,
      margin: EdgeInsets.all(10),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
