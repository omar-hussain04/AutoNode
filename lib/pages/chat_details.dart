import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/models/conversation.dart';

@NowaGenerated()
class ChatDetails extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const ChatDetails({super.key, required this.conversation});

  final Conversation conversation;

  @override
  State<ChatDetails> createState() {
    return _ChatDetailsState();
  }
}

@NowaGenerated()
class _ChatDetailsState extends State<ChatDetails> {
  final TextEditingController _messageController = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  /// Mock messages data
  /// Replace this with your actual data source (API or Database)
  late List<ChatMessage> _messages;

  /// Mock current user ID
  final String _currentUserId = 'current_user';

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  void _loadMessages() {
    _messages = [
      ChatMessage(
        id: '1',
        senderId: widget.conversation.otherUserId,
        senderName: widget.conversation.otherUserName,
        message:
            'Hi! I saw your profile and I\'m interested in your automation services.',
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        isRead: true,
      ),
      ChatMessage(
        id: '2',
        senderId: _currentUserId,
        senderName: 'You',
        message:
            'Hello! Thank you for reaching out. I\'d be happy to help. What kind of automation are you looking for?',
        timestamp: DateTime.now().subtract(
          const Duration(hours: 2, minutes: 45),
        ),
        isRead: true,
      ),
      ChatMessage(
        id: '3',
        senderId: widget.conversation.otherUserId,
        senderName: widget.conversation.otherUserName,
        message:
            'I need a bot that can automatically update my Google Sheets with data from my website forms.',
        timestamp: DateTime.now().subtract(
          const Duration(hours: 2, minutes: 30),
        ),
        isRead: true,
      ),
      ChatMessage(
        id: '4',
        senderId: _currentUserId,
        senderName: 'You',
        message:
            'That sounds like a great project! I have experience with Google Sheets API and form integrations. Can you tell me more about the form fields?',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: true,
      ),
      ChatMessage(
        id: '5',
        senderId: widget.conversation.otherUserId,
        senderName: widget.conversation.otherUserName,
        message: widget.conversation.lastMessage,
        timestamp: widget.conversation.lastMessageTime,
        isRead: false,
      ),
    ];
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) {
      return;
    }
    setState(() {
      _messages.add(
        ChatMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          senderId: _currentUserId,
          senderName: 'You',
          message: _messageController.text.trim(),
          timestamp: DateTime.now(),
          isRead: false,
        ),
      );
      _messageController.clear();
    });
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
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0.0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 20.0,
              backgroundImage: NetworkImage(
                widget.conversation.otherUserAvatar,
              ),
              onBackgroundImageError: (exception, stackTrace) {},
              child: widget.conversation.otherUserAvatar.isEmpty
                  ? Icon(
                      Icons.person,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    )
                  : null,
            ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.conversation.otherUserName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    'Active now',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isCurrentUser = message.senderId == _currentUserId;
                return Align(
                  alignment: isCurrentUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12.0),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.7,
                    ),
                    child: Column(
                      crossAxisAlignment: isCurrentUser
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 12.0,
                          ),
                          decoration: BoxDecoration(
                            color: isCurrentUser
                                ? Theme.of(context).colorScheme.primaryContainer
                                : Theme.of(
                                    context,
                                  ).colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(16.0),
                              topRight: const Radius.circular(16.0),
                              bottomLeft: isCurrentUser
                                  ? const Radius.circular(16.0)
                                  : const Radius.circular(4.0),
                              bottomRight: isCurrentUser
                                  ? const Radius.circular(4.0)
                                  : const Radius.circular(16.0),
                            ),
                          ),
                          child: Text(
                            message.message,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: isCurrentUser
                                      ? Theme.of(
                                          context,
                                        ).colorScheme.onPrimaryContainer
                                      : Theme.of(context).colorScheme.onSurface,
                                ),
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          _formatTimestamp(message.timestamp),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Theme.of(
                    context,
                  ).colorScheme.shadow.withValues(alpha: 0.1),
                  blurRadius: 8.0,
                  offset: const Offset(0.0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        filled: true,
                        fillColor: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHighest,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 12.0,
                        ),
                      ),
                      maxLines: null,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Material(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(24.0),
                    child: InkWell(
                      onTap: _sendMessage,
                      borderRadius: BorderRadius.circular(24.0),
                      child: Container(
                        padding: const EdgeInsets.all(12.0),
                        child: Icon(
                          Icons.send,
                          color: Theme.of(context).colorScheme.onPrimary,
                          size: 24.0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    if (difference.inDays == 0) {
      final hour = timestamp.hour > 12 ? timestamp.hour - 12 : timestamp.hour;
      final period = timestamp.hour >= 12 ? 'PM' : 'AM';
      return '${hour == 0 ? 12 : hour}:${timestamp.minute.toString().padLeft(2, '0')} ${period}';
    } else {
      if (difference.inDays == 1) {
        return 'Yesterday';
      } else {
        return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
      }
    }
  }
}
