import 'package:flutter/material.dart';

void main() => runApp(ChatApp());

class ChatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Map<String, String>> messages = [
    {
      "sender": "bot",
      "text": "Hi there! What's your name?",
      "avatar": "https://i.ibb.co/JHn5SKT/bot.png"
    },
  ];

  final TextEditingController _controller = TextEditingController();

  void sendMessage(String text) {
    if (text.isEmpty) return;

    setState(() {
      messages.add({
        "sender": "user",
        "text": text,
        "avatar": "https://i.ibb.co/9wTjYFF/person.png"
      });

      // Simulated bot reply
      messages.add({
        "sender": "bot",
        "text": "Nice to meet you, $text! 😊",
        "avatar": "https://i.ibb.co/JHn5SKT/bot.png"
      });
    });

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(title: Text("Bot Chat")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                bool isUser = messages[index]["sender"] == "user";
                return Row(
                  mainAxisAlignment:
                      isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
                  children: [
                    if (!isUser)
                      CircleAvatar(
                        backgroundImage:
                            NetworkImage(messages[index]["avatar"]!),
                      ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isUser ? Colors.green[200] : Colors.blue[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(messages[index]["text"]!),
                    ),
                    if (isUser)
                      CircleAvatar(
                        backgroundImage:
                            NetworkImage(messages[index]["avatar"]!),
                      ),
                  ],
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Type your message...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.blue),
                  onPressed: () => sendMessage(_controller.text),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
