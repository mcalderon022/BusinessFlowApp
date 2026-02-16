import 'package:flutter/material.dart';
import '../models.dart';
import '../api_service.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  _UserListScreenState createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final ApiService apiService = ApiService();
  late Future<List<User>> futureUsers;

  @override
  void initState() {
    super.initState();
    futureUsers = apiService.getUsers();
  }

  void _refreshList() {
    setState(() {
      futureUsers = apiService.getUsers();
    });
  }

  Future<void> _addUser() async {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final roleController = TextEditingController();

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add User'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                TextField(controller: nameController, decoration: const InputDecoration(hintText: "Name")),
                TextField(controller: emailController, decoration: const InputDecoration(hintText: "Email")),
                TextField(controller: roleController, decoration: const InputDecoration(hintText: "Role")),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Add'),
              onPressed: () async {
                final user = User(id: 0, name: nameController.text, email: emailController.text, role: roleController.text);
                await apiService.createUser(user);
                Navigator.of(context).pop();
                _refreshList();
              },
            ),
          ],
        );
      },
    );
  }
  
  Future<void> _deleteUser(int id) async {
    await apiService.deleteUser(id);
    _refreshList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: FutureBuilder<List<User>>(
        future: futureUsers,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final user = snapshot.data![index];
                return ListTile(
                  title: Text(user.name),
                  subtitle: Text('${user.email} - ${user.role}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _deleteUser(user.id),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('${snapshot.error}'));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addUser,
        child: const Icon(Icons.add),
      ),
    );
  }
}
