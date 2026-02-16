import 'package:flutter/material.dart';
import '../models.dart';
import '../api_service.dart';

class MessageListScreen extends StatefulWidget {
  const MessageListScreen({super.key});

  @override
  _MessageListScreenState createState() => _MessageListScreenState();
}

class _MessageListScreenState extends State<MessageListScreen> {
  final ApiService apiService = ApiService();
  late Future<List<Message>> futureMessages;

  @override
  void initState() {
    super.initState();
    futureMessages = apiService.getMessages();
  }

  void _refreshList() {
    setState(() {
      futureMessages = apiService.getMessages();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Instagram Messages')),
      body: FutureBuilder<List<Message>>(
        future: futureMessages,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final message = snapshot.data![index];
                return ListTile(
                  leading: const Icon(Icons.message),
                  title: Text(message.content),
                  subtitle: Text('From: ${message.senderId}\nTime: ${message.receivedAt}'),
                  isThreeLine: true,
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
        onPressed: _refreshList,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
