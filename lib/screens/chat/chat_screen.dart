import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  final String receiverId;
  final String receiverName;

  const ChatScreen({
    super.key,
    required this.receiverId,
    required this.receiverName,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1428),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1428),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        title: Text(
          widget.receiverName,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: const Center(
        child: Text(
          'Chat Screen',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
