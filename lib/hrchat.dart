import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'change_notifier.dart';
import 'hrpage/hrchat_screen.dart';

class HRChat extends StatefulWidget {
  final List<dynamic> data;

  const HRChat({super.key, 
    required this.data,
  });

  @override
  State<HRChat> createState() => _HRChatState();
}

class _HRChatState extends State<HRChat> {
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
                  builder: (context) => const HRchatScreen(
                  ),
                ),
              );
            },
            child: ListTile(
              leading: const CircleAvatar(child: Icon(CupertinoIcons.person)),
              title: const Text(''),
              subtitle: ListView.builder(
                shrinkWrap: true,
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  return Row(
                    children: [
                      Text(message.message),
                      const SizedBox(width: 8),
                      Text(
                        message.timestamp != null
                            ? '${message.timestamp.hour}:${message.timestamp.minute}'
                            : '',
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}