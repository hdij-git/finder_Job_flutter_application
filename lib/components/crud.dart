import 'dart:io';
import 'package:path/path.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Curd {
  getRequst(String url) async {
    try {
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var responsebody = jsonDecode(response.body);
        return responsebody;
      } else {
        print("Error${response.statusCode}");
      }
    } catch (e) {
      print("Error Catch $e");
    }
  }

  postRequst(String url, Map data) async {
    try {
      var response = await http.post(Uri.parse(url), body: data);
      if (response.statusCode == 200) {
        var responsebody = jsonDecode(response.body);
        return responsebody;
      } else {
        print("Error${response.statusCode}");
      }
    } catch (e) {
      print("Error Catch $e");
    }
  }

  postRequstWithFile(String url, Map data, File file) async {
    var requst = http.MultipartRequest("POST", Uri.parse(url));
    var length = await file.length();
    var stream = http.ByteStream(file.openRead());
    var multiparFile = http.MultipartFile("file", stream, length,
        filename: basename(file.path));
    requst.files.add(multiparFile);
    data.forEach((key, value) {
      requst.fields[key] = value;
    });
    var myrespones = await requst.send();
    var response = await http.Response.fromStream((myrespones));
    if (myrespones.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print("Error ${myrespones.statusCode}");
    }
  }
}
