import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../widgets/message_bubble.dart';
import '../widgets/input_bar.dart';
import '../services/gemini_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> messages = [];
  final ScrollController _scrollController = ScrollController();
  bool _isAwaitingResponse = false;

  // This is your existing logic - it remains unchanged.
  Future<void> _handleSend(String text) async {
    if (_isAwaitingResponse) return;

    setState(() {
      messages.add(ChatMessage(text: text, isUserMessage: true, timestamp: DateTime.now()));
      _isAwaitingResponse = true;
    });
    _scrollToBottom();

    try {
      final aiResponse = await GeminiService.sendMessage(text);
      setState(() {
        messages.add(ChatMessage(text: aiResponse, isUserMessage: false, timestamp: DateTime.now()));
      });
    } catch (e) {
      setState(() {
        messages.add(ChatMessage(text: 'Error: Could not connect to the AI.', isUserMessage: false, timestamp: DateTime.now()));
      });
    } finally {
      setState(() {
        _isAwaitingResponse = false;
      });
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // --- Title is now centered as requested ---
        title: const Text('Chat UI'), // Changed from "AI Chat by AMC Cardenas"
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty
                ? const Center(
              child: Text(
                'Send a message to start the conversation.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
                : ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(10.0),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return MessageBubble(message: messages[index]);
              },
            ),
          ),
          InputBar(onSendMessage: _handleSend, isEnabled: !_isAwaitingResponse),
        ],
      ),
    );
  }
}
