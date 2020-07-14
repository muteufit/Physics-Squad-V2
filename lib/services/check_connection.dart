import 'dart:async';

import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:flutter/material.dart';

class InternetConnectionChecker with ChangeNotifier {
  StreamSubscription<DataConnectionStatus> _listener;
  bool _hasConn = false;

  InternetConnectionChecker() {
    _checkConn();
  }
  Future _checkConn() async {
    _listener = DataConnectionChecker().onStatusChange.listen((status) {
      switch (status) {
        case DataConnectionStatus.connected:
          _setValue(true);
          break;

        case DataConnectionStatus.disconnected:
          _setValue(false);
          break;
      }
    });
  }

  bool get hasConn => _hasConn;

  _setValue(bool value) {
    _hasConn = value;
    notifyListeners();
  }

  void destroyStream() {
    print('stream destroyed');
    _listener.cancel();
  }
}
