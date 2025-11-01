// model/chat_message.dart

class ChatMessage {
  String email;
  String description;
  int timestamp;

  ChatMessage({
    required this.email,
    required this.description,
    required this.timestamp,
  });

  // Factory constructor to create a ChatMessage from a Map
  factory ChatMessage.fromMap(Map<dynamic, dynamic> map) {
    return ChatMessage(
      email: map['email'] ?? 'Unknown',
      description: map['description'] ?? '',
      timestamp: map['timestamp'] ?? DateTime.now().millisecondsSinceEpoch,
    );
  }

  // Convert a ChatMessage to a Map to store in the database
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'description': description,
      'timestamp': timestamp,
    };
  }
}
