import 'package:flutter/material.dart';

class TimeTableCard extends StatelessWidget {
  final String dName;
  final String place;
  final String type;
  final String time;
  final Color color;

  const TimeTableCard({
    this.color,
    this.dName,
    this.place,
    this.time,
    this.type,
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
              time ?? '',
              style: TextStyle(
                fontFamily: 'Sriracha',
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            ListTile(
              title: Text(
                dName,
                style: TextStyle(
                  fontFamily: 'Sriracha',
                  fontSize: MediaQuery.of(context).size.width / 20,
                  color: Colors.white,
                ),
              ),
              subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      place,
                      style: TextStyle(
                        fontFamily: 'Sriracha',
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      type,
                      style: TextStyle(
                        fontFamily: 'Sriracha',
                        color: Colors.white,
                      ),
                    ),
                  ]),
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
