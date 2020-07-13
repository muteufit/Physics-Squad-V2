import 'package:flutter/material.dart';
import 'package:physics_squad/services/save_local.dart';

class DarkMode with ChangeNotifier {
  bool _isDark = false;
  bool _isLight = true;
  DarkMode() {
    _initValue();
  }

  _initValue() async {
    LocalJsonDataFile _localJsonDataFile = LocalJsonDataFile();
    if (await _localJsonDataFile.checkFileExist('dark.json')) {
      var jsonData = await _localJsonDataFile.getDataFromJson('dark.json');
      jsonData == 'true' ? darkValue(true) : darkValue(false);
    }
  }

  // _savedValue() async {
  //   LocalJsonDataFile _localJsonDataFile = LocalJsonDataFile();
  //   if (await _localJsonDataFile.checkFileExist('dark.json')) {
  //     var jsonData = await _localJsonDataFile.getDataFromJson('dark.json');
  //     jsonData == 'true' ? darkValue(true) : darkValue(false);
  //   }
  // }
// _saveValue() async {
//     LocalJsonDataFile _localJsonDataFile = LocalJsonDataFile();
//     if (await _localJsonDataFile.checkFileExist('dark.json')) {
//       var jsonData = await _localJsonDataFile.getDataFromJson('dark.json');
//       //jsonData == 'true' ? darkValue(true) : darkValue(false);
//     }
//   }
  _setValue(bool value) async {
    LocalJsonDataFile _localJsonDataFile = LocalJsonDataFile();
    await _localJsonDataFile.setDatatoJson('$value', 'dark.json');
  }

  bool get isDark => _isDark;
  bool get isLight => _isLight;
  darkValue(bool value) {
    _isDark = value;
    _isLight = !value;
    notifyListeners();
    _setValue(value);
  }
}
