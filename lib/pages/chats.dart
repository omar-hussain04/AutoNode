import 'package:flutter/material.dart';
import 'package:autonode_1/models/conversation.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/components/conversation_card.dart';
import 'package:autonode_1/components/main_nav_with_post.dart';

@NowaGenerated()
class Chats extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const Chats({super.key});

  @override
  State<Chats> createState() {
    return _ChatsState();
  }
}

@NowaGenerated()
class _ChatsState extends State<Chats> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';

  /// Mock data for demonstration
  /// Replace this with your actual data source (API or Database)
  final List<Conversation> _allConversations = [
    Conversation(
      id: '1',
      otherUserId: 'user1',
      otherUserName: 'Sarah Johnson',
      otherUserAvatar:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
      lastMessage:
          'Sounds good, I will start working on the automation tomorrow.',
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 15)),
      unreadCount: 2,
    ),
    Conversation(
      id: '2',
      otherUserId: 'user2',
      otherUserName: 'Michael Chen',
      otherUserAvatar:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
      lastMessage: 'Perfect! Can you send me the project details?',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 2)),
      unreadCount: 0,
    ),
    Conversation(
      id: '3',
      otherUserId: 'user3',
      otherUserName: 'Emma Davis',
      otherUserAvatar:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200',
      lastMessage: 'Thank you for your help! The bot is working great now.',
      lastMessageTime: DateTime.now().subtract(const Duration(days: 1)),
      unreadCount: 0,
    ),
    Conversation(
      id: '4',
      otherUserId: 'user4',
      otherUserName: 'John Smith',
      otherUserAvatar:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200',
      lastMessage: 'Hey! Are you available for a new project?',
      lastMessageTime: DateTime.now().subtract(const Duration(days: 2)),
      unreadCount: 1,
    ),
    Conversation(
      id: '5',
      otherUserId: 'user5',
      otherUserName: 'Alex Morgan',
      otherUserAvatar:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200',
      lastMessage: 'I need help with my Google Sheets integration.',
      lastMessageTime: DateTime.now().subtract(const Duration(days: 3)),
      unreadCount: 0,
    ),
  ];

  List<Conversation> get _filteredConversations {
    if (_searchQuery.isEmpty) {
      return _allConversations;
    }
    return _allConversations.where((conversation) {
      final nameLower = conversation.otherUserName.toLowerCase();
      final messageLower = conversation.lastMessage.toLowerCase();
      final queryLower = _searchQuery.toLowerCase();
      return nameLower.contains(queryLower) ||
          messageLower.contains(queryLower);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Messages',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search for a conversation...',
                      prefixIcon: Icon(
                        Icons.search,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                setState(() {
                                  _searchController.clear();
                                  _searchQuery = '';
                                });
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerHighest,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 12.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _filteredConversations.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _searchQuery.isNotEmpty
                                ? Icons.search_off
                                : Icons.chat_bubble_outline,
                            size: 64.0,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant
                                .withValues(alpha: 0.5),
                          ),
                          const SizedBox(height: 16.0),
                          Text(
                            _searchQuery.isNotEmpty
                                ? 'No conversations found'
                                : 'No messages yet',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                          const SizedBox(height: 8.0),
                          Text(
                            _searchQuery.isNotEmpty
                                ? 'Try a different search term'
                                : 'Start a conversation with someone',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant
                                      .withValues(alpha: 0.7),
                                ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      itemCount: _filteredConversations.length,
                      itemBuilder: (context, index) => ConversationCard(
                        conversation: _filteredConversations[index],
                      ),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const MainNavWithPost(currentIndex: 3),
    );
  }
}
