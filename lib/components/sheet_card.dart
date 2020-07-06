import 'package:flutter/material.dart';
import 'package:physics_squad/constans.dart';

class SheetCard extends StatelessWidget {
  final String dName;
  final Widget todo;
  final String day;
  final String id;

  const SheetCard({
    this.dName,
    this.todo,
    this.day,
    this.id,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  day ?? '',
                  style: textStyleEnglish(context: context),
                ),
                Text(id),
              ],
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.white,
                child: Image.asset('assets/sheet.png'),
                radius: MediaQuery.of(context).size.width / 16.6,
              ),
              title: Text(
                dName,
                style: textStyleEnglish(context: context),
              ),
              subtitle: todo,
            ),
          ],
        ),
      ),
      margin: EdgeInsets.all(10),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
