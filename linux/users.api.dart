import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map> fetchUsers(id) async {
  String url = "http://10.42.0.103/ehumanis/staff_login.php?id=$id";
  final response = await http.get(Uri.parse(url));
  var data = jsonDecode(response.body);
  return data;
}