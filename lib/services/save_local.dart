import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

void setDatatoJson(Map<String, dynamic> content) async {
  Directory appDocDir = await getApplicationDocumentsDirectory();
  print(appDocDir.path);
  File file = File(appDocDir.path + "/" + 'timetable.json');
  if (file.existsSync()) {
    file.writeAsStringSync(json.encode(content));
  } else {
    file.createSync();
    file.writeAsStringSync(json.encode(content));
  }
}

dynamic getDataFromJson() async {
  Directory appDocDir = await getApplicationDocumentsDirectory();
  File file = File(appDocDir.path + "/" + 'timetable.json');
  if (file.existsSync()) {
    return json.decode(file.readAsStringSync());
  } else {
    return 404;
  }
}
