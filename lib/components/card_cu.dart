import 'package:flutter/material.dart';

class CardCU extends StatelessWidget {
  final String mainTitle;
  final Widget subTitle;
  final Widget leading;
  final String note;
  final Widget trailing;
  final Color color;
  final bool timetable;

  const CardCU({
    this.timetable = false,
    this.color,
    this.mainTitle,
    this.subTitle,
    this.leading,
    this.note,
    this.trailing,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              note ?? '',
              style: TextStyle(
                fontSize: 20,
                color: timetable ? Colors.white : Colors.black38,
              ),
            ),
            ListTile(
              leading: leading,
              title: Text(
                mainTitle,
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width / 20,
                  color: timetable ? Colors.white : Colors.black38,
                ),
              ),
              subtitle: subTitle,
              trailing: trailing,
            ),
          ],
        ),
      ),
      color: color ?? Colors.white,
      margin: EdgeInsets.all(10),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
