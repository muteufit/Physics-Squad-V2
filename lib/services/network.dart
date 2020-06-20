import 'package:http/http.dart';
import 'dart:convert';

class Networking {
  Future getData(String url) async {
    // print(1);
    var response = await get(url);
    // print(response.statusCode);
    if (response.body == 'their\'s no sheets') {
      return response.body;
    }
    var data = json.decode(response.body);
    return data;
  }
}
