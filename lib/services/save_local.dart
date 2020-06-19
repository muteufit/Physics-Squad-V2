import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

void setDatatoJson(dynamic content, String fileName) async {
  Directory appDocDir = await getApplicationDocumentsDirectory();
  File file = File(appDocDir.path + "/" + fileName);
  if (await checkFileExist(fileName)) {
    file.writeAsStringSync(json.encode(content));
  } else {
    file.createSync();
    file.writeAsStringSync(json.encode(content));
  }
}

dynamic getDataFromJson(String fileName) async {
  Directory appDocDir = await getApplicationDocumentsDirectory();
  File file = File(appDocDir.path + "/" + fileName);
  if (await checkFileExist(fileName)) {
    return json.decode(file.readAsStringSync());
  } else {
    return 404;
  }
}

dynamic checkFileExist(String fileName) async {
  Directory appDocDir = await getApplicationDocumentsDirectory();
  File file = File(appDocDir.path + "/" + fileName);
  return file.existsSync();
}
