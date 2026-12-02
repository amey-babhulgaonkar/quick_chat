import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:quick_chat/screens/chat/chat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _logout() async {
  try {
    await FirebaseAuth.instance.signOut();
    debugPrint('Logout successful');
  } catch (e) {
    debugPrint('Logout failed: $e');
  }
}

  final database = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: 'https://quick-chat-2039a-default-rtdb.asia-southeast1.firebasedatabase.app',
  );
  User? get currentUser => FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1428),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1428),
        title: const Text('Quick Chat', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: StreamBuilder(
        stream: database.ref('users').onValue,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Something went wrong',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data?.snapshot.value;

          if (data == null) {
            return const Center(
              child: Text(
                'No users found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final users = Map<String, dynamic>.from(data as Map);

          final otherUsers = users.entries
              .where((entry) => entry.key != currentUser?.uid)
              .toList();

          if (otherUsers.isEmpty) {
            return const Center(
              child: Text(
                'No other users registered yet',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return ListView.builder(
            itemCount: otherUsers.length,
            itemBuilder: (context, index) {
              final user = Map<String, dynamic>.from(
                otherUsers[index].value as Map,
              );

              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(
                  user['name'] ?? 'Unknown User',
                  style: const TextStyle(color: Colors.white),
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  color: Colors.white70,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatScreen(
                        receiverId: otherUsers[index].key,
                        receiverName: user['name'] ?? 'Unknown User',
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
