import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController = TextEditingController();

  final List<Map<String, dynamic>> chats = [
    {"isMe": false, "text": "Halo kak 👋 Ada yang bisa dibantu?"},
  ];

  void sendMessage() {
    if (messageController.text.trim().isEmpty) {
      return;
    }

    final text = messageController.text;

    setState(() {
      chats.add({"isMe": true, "text": text});
    });

    messageController.clear();

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        chats.add({
          "isMe": false,
          "text": "Baik kak 😄 kami bantu ya terkait \"$text\"",
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(title: const Text("Chat Seller")),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),

              itemCount: chats.length,

              itemBuilder: (context, index) {
                final chat = chats[index];

                final isMe = chat["isMe"];

                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),

                    decoration: BoxDecoration(
                      color: isMe ? Colors.pink : Colors.white,

                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Text(
                      chat["text"],

                      style: TextStyle(
                        color: isMe ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(14),

            color: Colors.white,

            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,

                    decoration: InputDecoration(
                      hintText: "Tulis pesan...",

                      filled: true,

                      fillColor: Colors.grey.shade100,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                CircleAvatar(
                  backgroundColor: Colors.pink,

                  child: IconButton(
                    onPressed: sendMessage,

                    icon: const Icon(Icons.send, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
