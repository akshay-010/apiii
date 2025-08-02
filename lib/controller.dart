import 'dart:convert';
import 'package:http/http.dart' as http;

class Apiclass {
  Future<List<dynamic>> fetchData() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print(data); // prints list of posts
      return data;
    } else {
      print('Failed: ${response.statusCode}');
      return []; // ✅ Return empty list on failure
    }
  }
}