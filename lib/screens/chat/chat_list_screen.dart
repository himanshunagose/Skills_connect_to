import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../../models/chat_model.dart';
import '../../app/constants.dart';
import 'chat_detail_screen.dart'; // To be created

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  Box<ChatConversationModel>? _chatBox;

  @override
  void initState() {
    super.initState();
    _chatBox = Hive.box<ChatConversationModel>(AppConstants.kChatsBox);
    // Seed dummy chat if empty
    if (_chatBox!.isEmpty) {
      _seedChats();
    }
  }

  void _seedChats() {
    // Generate some dummy chats
    final now = DateTime.now();
    _chatBox!.put(
        '1',
        ChatConversationModel(
          id: '1',
          participantIds: ['user_1', 'worker_5'],
          updatedAt: now,
          unreadCount: 2,
          lastMessage: ChatMessageModel(
            id: '101',
            senderId: 'worker_5',
            text: 'Hi, are you available tomorrow?',
            type: 'text',
            timestamp: now.subtract(const Duration(minutes: 5)),
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: ValueListenableBuilder(
        valueListenable: _chatBox!.listenable(),
        builder: (context, Box<ChatConversationModel> box, _) {
          if (box.isEmpty) {
            return const Center(child: Text('No messages yet'));
          }

          final chats = box.values.toList();
          chats.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: chats.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final chat = chats[index];
              return ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => ChatDetailScreen(chatId: chat.id)),
                  );
                },
                leading: CircleAvatar(
                  radius: 28,
                  backgroundImage:
                      const NetworkImage('https://i.pravatar.cc/150?u=5'),
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                ),
                title: const Text(
                  'John Plumber', // Dummy name for now
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  chat.lastMessage?.text ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: chat.unreadCount > 0
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: chat.unreadCount > 0 ? Colors.black : Colors.grey,
                  ),
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      DateFormat.jm().format(chat.updatedAt),
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    if (chat.unreadCount > 0)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${chat.unreadCount}',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 10),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
