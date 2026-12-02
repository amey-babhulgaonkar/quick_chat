
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';

class ChatService {
  final FirebaseDatabase database = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL:
        'https://quick-chat-2039a-default-rtdb.asia-southeast1.firebasedatabase.app',
  );

  String get currentUserId {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw StateError('No authenticated user found');
    }

    return user.uid;
  }

  String generateConversationId(String receiverId) {
    final ids = [currentUserId, receiverId]..sort();

    return '${ids[0]}_${ids[1]}';
  }

  Future<void> initializeConversation(String receiverId) async {
    final conversationId = generateConversationId(receiverId);

    final chatRef = database.ref('chats/$conversationId');

    final snapshot = await chatRef.get();

    if (!snapshot.exists) {
      await chatRef.set({
        'participants': {
          currentUserId: true,
          receiverId: true,
        },
      });
    }
  }

  Future<void> sendMessage(String receiverId, String text) async {
    final trimmedText = text.trim();

    if (trimmedText.isEmpty) return;

    final conversationId = generateConversationId(receiverId);

    final messageRef = database
        .ref('chats/$conversationId/messages')
        .push();

    await messageRef.set({
      'senderId': currentUserId,
      'text': trimmedText,
      'timestamp': ServerValue.timestamp,
    });
  }

  Stream<DatabaseEvent> getMessages(String receiverId) {
    final conversationId = generateConversationId(receiverId);

    return database
        .ref('chats/$conversationId/messages')
        .orderByChild('timestamp')
        .onValue;
  }

  Future<void> editMessage(
    String receiverId,
    String messageId,
    String newText,
  ) async {
    final text = newText.trim();

    if (text.isEmpty) return;

    final conversationId = generateConversationId(receiverId);

    await database
        .ref('chats/$conversationId/messages/$messageId')
        .update({
          'text': text,
        });
  }

  Future<void> deleteMessage(
    String receiverId,
    String messageId,
  ) async {
    final conversationId = generateConversationId(receiverId);

    await database
        .ref('chats/$conversationId/messages/$messageId')
        .remove();
  }
}
