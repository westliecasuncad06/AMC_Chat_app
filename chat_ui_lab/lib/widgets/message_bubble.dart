import 'package:flutter/material.dart';
import 'package:chat_ui_lab/models/chat_message.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isUser = message.isUserMessage;

    return Container(
      // --- ChatGPT style: Full-width containers with padding ---
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      color: isUser ? theme.colorScheme.primary : theme.colorScheme.secondary,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Icon for AI or User ---
          CircleAvatar(
            backgroundColor: isUser ? Colors.blue : Colors.green,
            radius: 16,
            child: Icon(
              isUser ? Icons.person_outline : Icons.auto_awesome, // Awesome AI icon
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 15),
          // --- Message Text ---
          Expanded(
            child: Text(
              message.text,
              style: const TextStyle(fontSize: 16, height: 1.4), // Improved line spacing
            ),
          ),
        ],
      ),
    );
  }
}
