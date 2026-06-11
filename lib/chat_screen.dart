import 'package:flutter/material.dart';
import 'package:whats_app/model/chat.dart';

class ChatScreen extends StatefulWidget {
  final Chat chat;

  const ChatScreen({super.key, required this.chat});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Map<String, dynamic>> _messages = [];

  final TextEditingController _messageController = TextEditingController();

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final now = DateTime.now();
    final time = '${now.hour}:${now.minute.toString().padLeft(2, '0')}';

    setState(() {
      _messages.add({
        'text': text,
        'isMe': true,
        'time': time,
        'status': 'sent',
      });
      _messageController.clear();
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        final lastMessage = _messages.lastWhere((msg) => msg['isMe'] == true);
        lastMessage['status'] = 'delivered';
      });
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        final lastMessage = _messages.lastWhere((msg) => msg['isMe'] == true);
        lastMessage['status'] = 'read';
      });
    });
  }

  Widget _getStatusIcon(String status) {
    switch (status) {
      case 'sent':
        return const Icon(
          Icons.check,
          size: 16,
          color: Colors.grey,
        );
      case 'delivered':
        return const Icon(
          Icons.done_all,
          color: Colors.grey,
          size: 16,
        );

      case 'read':
        return const Icon(
          Icons.done_all,
          color: Color.fromARGB(255, 28, 101, 235),
          size: 16,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Row(
          textDirection: TextDirection.rtl,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(widget.chat.imageUrl),
              child: widget.chat.imageUrl.isEmpty
                  ? const Icon(Icons.person, size: 20)
                  : null,
            ),
            const SizedBox(width: 10),
            Text(
              widget.chat.name,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? const Center(
                    child: Text(
                      'لا توجد رسائل بعد\n ابدأ المحادثة',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.all(10),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[_messages.length - 1 - index];
                      final isMe = message['isMe'] as bool;
                      return _buildMessageBubble(
                        message['text'],
                        message['time'],
                        isMe,
                        message['status'],
                      );
                    },
                  ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(
      String text, String time, bool isMe, String status) {
    return Align(
      alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color:
              isMe ? const Color.fromARGB(255, 57, 147, 32) : Colors.grey[800],
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(15),
            topRight: const Radius.circular(15),
            bottomLeft: isMe ? Radius.zero : const Radius.circular(15),
            bottomRight: isMe ? const Radius.circular(15) : Radius.zero,
          ),
        ),
        child: Column(
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isMe) ...[
                  _getStatusIcon(status),
                  const SizedBox(width: 5),
                ],
                Text(
                  time,
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: _sendMessage,
            icon: Transform(
              alignment: Alignment.center,
              transform: Matrix4.rotationY(3.1416), // يعكس الأيقونة أفقياً
              child: const Icon(Icons.send, color: Colors.green),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.mic, color: Colors.green),
            onPressed: () {},
          ),
          Expanded(
            child: TextField(
              controller: _messageController,
              style: const TextStyle(color: Colors.white),
              textDirection: TextDirection.rtl,
              decoration: InputDecoration(
                hintText: "اكتب رسالة...",
                hintStyle: const TextStyle(color: Colors.grey),
                hintTextDirection: TextDirection.rtl,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[800],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
        ],
      ),
    );
  }
}
