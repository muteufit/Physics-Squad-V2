import 'package:flutter/material.dart';
import 'package:physics_squad/constans.dart';

class SheetCard extends StatelessWidget {
  final String mainTitle;
  final Widget subTitle;
  final Widget leading;
  final String note;
  final Widget trailing;
  final Color color;

  const SheetCard({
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
              style: textStyleEnglish(context: context),
            ),
            ListTile(
              leading: leading,
              title: Text(
                mainTitle,
                style: textStyleEnglish(context: context),
              ),
              subtitle: subTitle,
              trailing: trailing,
            ),
          ],
        ),
      ),
      color: color,
      margin: EdgeInsets.all(10),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
