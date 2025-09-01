import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Todo>> fetchTodos() async {
    final uri = Uri.parse('$baseUrl/todos');
    try {
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception("Failed to load todos please try again");
      }
      return List<Todo>.from((jsonDecode(response.body) as List)
          .map((todo) => Todo.fromJson(todo as Map<String, dynamic>)));
    } catch (e, st) {
      print("error => $e, $st");
      throw Exception("Error while fetching todos");
    }
  }
}
