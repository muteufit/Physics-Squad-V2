import 'dart:convert';
import 'dart:io';
import 'package:physics_squad/services/network.dart';
import 'package:path_provider/path_provider.dart';

Future<void> setDatatoJson(dynamic content, String fileName) async {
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

getAndStoreData(String url, String jsonFileName) async {
  Networking _networking = Networking();
  var contentStudent = await _networking.getData(url);
  //print(contentStudent);
  if (contentStudent == 'error') {
    var data = await getDataFromJson(jsonFileName);
    return data;
  }
  await setDatatoJson(contentStudent, jsonFileName);
  return contentStudent;
}
