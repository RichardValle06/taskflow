import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/task.dart';
import '../models/user.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Task>> getTasks() async {
    final response = await http
        .get(Uri.parse('$baseUrl/todos'))
        .timeout(const Duration(seconds: 20));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((item) => Task.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    throw Exception('No se pudieron cargar las tareas');
  }

  Future<List<User>> getUsers() async {
    final response = await http
        .get(Uri.parse('$baseUrl/users'))
        .timeout(const Duration(seconds: 20));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    throw Exception('No se pudieron cargar los usuarios');
  }
}
