import 'package:flutter/material.dart';
import '../models.dart';
import '../api_service.dart';

class WorkItemListScreen extends StatefulWidget {
  const WorkItemListScreen({super.key});

  @override
  _WorkItemListScreenState createState() => _WorkItemListScreenState();
}

class _WorkItemListScreenState extends State<WorkItemListScreen> {
  final ApiService apiService = ApiService();
  late Future<List<WorkItem>> futureWorkItems;

  @override
  void initState() {
    super.initState();
    futureWorkItems = apiService.getWorkItems();
  }

  void _refreshList() {
    setState(() {
      futureWorkItems = apiService.getWorkItems();
    });
  }

  Future<void> _addWorkItem() async {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add Work Item'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                TextField(controller: titleController, decoration: const InputDecoration(hintText: "Title")),
                TextField(controller: descriptionController, decoration: const InputDecoration(hintText: "Description")),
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
                final item = WorkItem(id: 0, title: titleController.text, description: descriptionController.text, status: "Pending", assignedUserId: null);
                await apiService.createWorkItem(item);
                Navigator.of(context).pop();
                _refreshList();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteWorkItem(int id) async {
    await apiService.deleteWorkItem(id);
    _refreshList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Work Items')),
      body: FutureBuilder<List<WorkItem>>(
        future: futureWorkItems,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final item = snapshot.data![index];
                return ListTile(
                  title: Text(item.title),
                  subtitle: Text(item.status),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _deleteWorkItem(item.id),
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
        onPressed: _addWorkItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}
