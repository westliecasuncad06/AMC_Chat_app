// lib/models/chat_message.dart

// No imports are needed in this file.

class ChatMessage {
  final String text;
  final DateTime timestamp;
  final bool isUserMessage;

  ChatMessage({
    required this.text,
    required this.timestamp,
    required this.isUserMessage,
  });
}
