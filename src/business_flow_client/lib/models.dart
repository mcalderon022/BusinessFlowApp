class User {
  final int id;
  final String name;
  final String email;
  final String role;

  User({required this.id, required this.name, required this.email, required this.role});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
    };
  }
}

class WorkItem {
  final int id;
  final String title;
  final String description;
  final String status;
  final int? assignedUserId;

  WorkItem({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    this.assignedUserId,
  });

  factory WorkItem.fromJson(Map<String, dynamic> json) {
    return WorkItem(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      status: json['status'],
      assignedUserId: json['assignedUserId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status,
      'assignedUserId': assignedUserId,
    };
  }
}

class Message {
  final int id;
  final String instagramId;
  final String senderId;
  final String content;
  final String receivedAt;

  Message({
    required this.id,
    required this.instagramId,
    required this.senderId,
    required this.content,
    required this.receivedAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      instagramId: json['instagramId'],
      senderId: json['senderId'],
      content: json['content'],
      receivedAt: json['receivedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'instagramId': instagramId,
      'senderId': senderId,
      'content': content,
      'receivedAt': receivedAt,
    };
  }
}
