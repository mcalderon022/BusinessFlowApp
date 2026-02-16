import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

class ApiService {
  final String baseUrl = "http://localhost:5000/api"; // Default .NET API URL

  Future<List<User>> getUsers() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => User.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }

  Future<void> createUser(User user) async {
    final response = await http.post(
      Uri.parse('$baseUrl/users'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(user.toJson()),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to create user');
    }
  }

    Future<void> updateUser(User user) async {
    final response = await http.put(
      Uri.parse('$baseUrl/users/${user.id}'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(user.toJson()),
    );
    if (response.statusCode != 204) {
      throw Exception('Failed to update user');
    }
  }

  Future<void> deleteUser(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/users/$id'));
    if (response.statusCode != 204) {
      throw Exception('Failed to delete user');
    }
  }
  
  // Work Items
   Future<List<WorkItem>> getWorkItems() async {
    final response = await http.get(Uri.parse('$baseUrl/workitems'));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => WorkItem.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load work items');
    }
  }

  Future<void> createWorkItem(WorkItem item) async {
    final response = await http.post(
      Uri.parse('$baseUrl/workitems'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(item.toJson()),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to create work item');
    }
  }
  
    Future<void> updateWorkItem(WorkItem item) async {
    final response = await http.put(
      Uri.parse('$baseUrl/workitems/${item.id}'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(item.toJson()),
    );
    if (response.statusCode != 204) {
      throw Exception('Failed to update work item');
    }
  }

  Future<void> deleteWorkItem(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/workitems/$id'));
    if (response.statusCode != 204) {
      throw Exception('Failed to delete work item');
    }
  }

  // Instagram Messages
  Future<List<Message>> getMessages() async {
    final response = await http.get(Uri.parse('$baseUrl/instagram/messages')); 
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Message.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load messages');
    }
  }
}
