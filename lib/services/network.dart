import 'package:http/http.dart';
import 'dart:convert';

class Networking {
  Future getData(String url) async {
    var response = await get(url);
    print(response.statusCode);
    print(response.body.runtimeType);
    return ['sda', 'dassd'];
  }
}
