import 'dart:convert';
import 'dart:developer';

import 'package:frontend/models/task.dart';
import 'package:http/http.dart' as http;

class TaskService {
  String baseUrl = "http://10.0.2.2:8080/tasks";

  Future<List<Task>> fetchTasks() async {
    final uri = Uri.parse(baseUrl);
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        List<Task> list = jsonList.map((json) => Task.fromJson(json)).toList();
        return list;
      } else {
        throw Exception("Erro ao carregar tasks");
      }
    } catch (e) {
      throw Exception("Erro de conexão");
    }
  }

  Future<Task> fetchTaskById(int id) async {
    final uri = Uri.parse('$baseUrl/$id');
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final Task task = Task.fromJson(jsonDecode(response.body));
        return task;
      } else if (response.statusCode == 404) {
        throw Exception("Não encontrado");
      } else {
        throw Exception("Erro ao carregar task");
      }
    } catch (e) {
      throw Exception("Erro de conexão");
    }
  }

  Future<Task> addTask(Task task) async {
    final uri = Uri.parse(baseUrl);
    try {
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: task.toJson(),
      );
      if (response.statusCode == 201) {
        final Task task = Task.fromJson(jsonDecode(response.body));
        return task;
      } else {
        throw Exception("Erro ao adicionar task");
      }
    } catch (e) {
      throw Exception("Erro de conexão");
    }
  }

  Future<Task> updateTask(Task task) async {
    final uri = Uri.parse('$baseUrl/${task.id}');
    try {
      final response = await http.patch(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(task.toJson()),
      );
      if (response.statusCode == 200) {
        final Task task = Task.fromJson(jsonDecode(response.body));
        return task;
      } else if (response.statusCode == 404) {
        throw Exception("Não encontrado");
      } else {
        throw Exception("Erro ao atualizar task");
      }
    } catch (e) {
      throw Exception("Erro de conexão");
    }
  }

  Future<void> deleteTask(int id) async {
    final uri = Uri.parse('$baseUrl/$id');
    try {
      final response = await http.delete(uri);
      if (response.statusCode == 200) {
        log("Sucesso ao deletar");
      } else if (response.statusCode == 404) {
        throw Exception("Não encontrado");
      } else {
        throw Exception("Erro ao deletar task");
      }
    } catch (e) {
      throw Exception("Erro de conexão");
    }
  }

  Future<Task> toggleDone(bool done, String id) async {
    final uri = Uri.parse('$baseUrl/$id');
    try {
      final response = await http.patch(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"done": done}),
      );

      if (response.statusCode == 200) {
        return Task.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Erro ao atualizar conclusão");
      }
    } catch (e) {
      throw Exception("Erro de conexão");
    }
  }
}
