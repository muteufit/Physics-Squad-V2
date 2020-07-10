import 'dart:convert';
import 'dart:io';
import 'package:physics_squad/services/network.dart';
import 'package:path_provider/path_provider.dart';

class LocalJsonDataFile {
  Future<dynamic> checkFileExist(String fileName) async {
    Directory appDocDir = await getApplicationDocumentsDirectory();
    File file = File(appDocDir.path + "/" + fileName);
    return file.existsSync();
  }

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

  Future<dynamic> getDataFromJson(String fileName) async {
    Directory appDocDir = await getApplicationDocumentsDirectory();
    File file = File(appDocDir.path + "/" + fileName);
    if (await checkFileExist(fileName)) {
      return json.decode(file.readAsStringSync());
    } else {
      return 404;
    }
  }

  Future<dynamic> getAndStoreData(String url, String jsonFileName) async {
    Networking _networking = Networking();
    var contentStudent = await _networking.getData(url);
    if (contentStudent == 'error') {
      var data = await getDataFromJson(jsonFileName);
      return data;
    }
    await setDatatoJson(contentStudent, jsonFileName);
    return contentStudent;
  }
}
