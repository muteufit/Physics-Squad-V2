import 'package:flutter/material.dart';
import 'package:physics_squad/services/save_local.dart';

class DarkMode with ChangeNotifier {
  bool _isDark = false;

  DarkMode() {
    _savedValue();
  }

  _savedValue() async {
    if (await checkFileExist('dark.json')) {
      var jsonData = await getDataFromJson('dark.json');
      jsonData == 'true' ? darkValue(true) : darkValue(false);
    }
  }

  _setValue(bool value) async {
    await setDatatoJson('$value', 'dark.json');
  }

  bool get isDark => _isDark;

  darkValue(bool value) {
    _isDark = value;
    notifyListeners();
    _setValue(value);
  }
}
