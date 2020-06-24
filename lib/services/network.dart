import 'package:http/http.dart';
import 'dart:convert';

class Networking {
  Future getData(String url) async {
    var response = await get(url);
    if (response.body == 'their\'s no sheets') {
      return response.body;
    }
    var data;
    response.statusCode > 399
        ? data = 'error'
        : data = json.decode(response.body);
    return data;
  }
}
