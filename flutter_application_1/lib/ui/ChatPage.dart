import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/model/ChatMessage.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _messageController = TextEditingController();
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref().child('flash');
  final User? currentUser = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      // Create a new ChatMessage object
      ChatMessage newMessage = ChatMessage(
        email: currentUser?.email ?? 'Unknown',
        description: _messageController.text,
        timestamp: DateTime.now().millisecondsSinceEpoch,
      );

      // Save the message to Firebase
      await _dbRef.push().set(newMessage.toMap());

      // Clear the message field
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Group Chat'),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: StreamBuilder(
              stream: _dbRef.orderByChild('timestamp').onValue,
              builder: (context, snapshot) {
                if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
                  debugPrint("Snapshot has data: ${snapshot.data!.snapshot.value}");

                  // Get the map of chat messages from the snapshot
                  Map<dynamic, dynamic> chatMap = snapshot.data!.snapshot.value as Map<dynamic, dynamic>? ?? {};

                  if (chatMap.isEmpty) {
                    return const Center(child: Text('No messages yet.'));
                  }

                  // Convert each map entry into a ChatMessage object and sort by timestamp
                  List<ChatMessage> chatMessages = chatMap.entries
                      .map((entry) => ChatMessage.fromMap(entry.value))
                      .toList();
                  
                  chatMessages.sort((a, b) => a.timestamp.compareTo(b.timestamp));

                  return ListView.builder(
                    itemCount: chatMessages.length,
                    itemBuilder: (context, index) {
                      var chatMessage = chatMessages[index];
                      bool isUser = chatMessage.email == currentUser?.email;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                        child: Align(
                          alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: isUser ? Colors.blue[200] : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  chatMessage.email,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  chatMessage.description,
                                  style: TextStyle(
                                    color: isUser ? Colors.white : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  debugPrint("Error in snapshot: ${snapshot.error}");
                  return const Center(child: Text('Something went wrong.'));
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      labelText: 'Enter your message',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
