import 'package:demo1/chatroom.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../change_notifier.dart';

class ChatList extends StatefulWidget {
  final List<dynamic> data;

  const ChatList({super.key, required this.data});

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  @override
  Widget build(BuildContext context) {
    final messageProvider = Provider.of<MessageProvider>(context);
    final messages = messageProvider.messages;

    return Card(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Chat'),
        ),
        body: Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => MessageScreen(
                    myHr: widget.data[0]['myhr'],
                  ),
                ),
              );
            },
            child: ListTile(
              leading: const CircleAvatar(child: Icon(CupertinoIcons.person)),
              title: Text('${widget.data[0]['myhr']}'),
              subtitle: Column(
                children: messages.map((message) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        Text(message.message),
                        const SizedBox(width: 200),
                        Text(
                          message.timestamp != null
                              ? '${message.timestamp.hour}:${message.timestamp.minute}'
                              : '',
                          style: const TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
