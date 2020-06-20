import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void showUpdateDialog(BuildContext context, String url) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Update'),
        content: Text('Newer Version Availible'),
        actions: <Widget>[
          FlatButton(
            child: Text('Later'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          FlatButton(
            child: Text('Download'),
            color: Colors.blue,
            onPressed: () async {
              if (await canLaunch(url)) {
                await launch(url);
                Navigator.of(context).pop();
              } else {
                throw 'Could not launch $url';
              }
            },
          ),
        ],
      );
    },
  );
}
