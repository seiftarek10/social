import 'dart:convert';

import 'package:http/http.dart' as http;

class HttpService {
  final String _baseurl = 'https://dummyjson.com';
  Future<Map<String, dynamic>> fetch({required String endPoint}) async {
    final rowData = await http.get(Uri.parse('$_baseurl/$endPoint'));
    final data = jsonDecode(rowData.body);

    return data;
  }
}
