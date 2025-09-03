import 'package:demo1/sharedpref.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'change_notifier.dart';

class Message {
  final String message;
  final bool isSent;
  final String senderId;
  final String receiverId;
  final DateTime timestamp;

  Message({
    required this.message,
    required this.isSent,
    required this.senderId,
    required this.receiverId,
    required this.timestamp,
  });
}

class MessageScreen extends StatefulWidget {

  final String myHr;

  const MessageScreen({super.key, required this.myHr});

  @override
  _MessageScreenState createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  TextEditingController messageController = TextEditingController();
  ScrollController _scrollController = ScrollController();

  String? staffId;
  String? sId;
  String? divisionID;
  String? regionID;
  String? stationID;
  String? userRole;
  String? idHr;
  String? name;
  Future<void>? _sendMessageFuture;
  bool _isSendingMessage = false;

  @override
  void initState() {
    super.initState();
    SharedPref.initialize();
    _scrollController = ScrollController();
    retrieveValues();

  }

  Future<void> retrieveValues() async {
    final sharedPref = await SharedPref.getInstance();
    final retrievedStaffId = sharedPref.getStaff();
    final retrievedSId = sharedPref.getSId();
    final retrievedRegion = sharedPref.getRegionID();
    final retrievedDivision = sharedPref.getDivisionID();
    final retrievedStation = sharedPref.getStationID();
    final retrievedUser = sharedPref.getuserRole();
    final retrievedHRid = sharedPref.getIdHr();
    final retrievedName = sharedPref.getName();


    setState(() {
      staffId = retrievedStaffId;
      sId = retrievedSId;
      divisionID = retrievedDivision;
      regionID = retrievedRegion;
      stationID = retrievedStation;
      userRole = retrievedUser;
      idHr = retrievedHRid;
      name = retrievedName;

    });
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  Future<void> sendMessage() async {
    // Check if a message is already being sent
    if (_isSendingMessage) {
      return;
    }

    setState(() {
      _isSendingMessage = true;
    });

    String url = 'http://192.168.137.232/ehumanis/chat.php';

    // Data to be sent in the POST request
    Map<String, String> data = {
      'staff_id': staffId ?? '',
      's_id': sId ?? '',
      'station_id': stationID ?? '',
      'division_id': divisionID ?? '',
      'region_id': regionID ?? '',
      'sent_message': messageController.text,
      'user_role': userRole ?? '',
    };

    try {
      // Send the POST request
      http.Response response = await http.post(Uri.parse(url), body: data);

      if (response.statusCode == 200) {
        print('Message sent successfully!');

        setState(() {
          final messageProvider =
          Provider.of<MessageProvider>(context, listen: false);
          final newMessage = Message(
            message: messageController.text,
            isSent: true,
            senderId: staffId ?? '',
            receiverId: idHr ?? '',
            timestamp: DateTime.now(),
          );

          messageProvider.addMessage(newMessage);

          messageController.clear();
          _isSendingMessage = false;

          print('Message: ${newMessage.message}');
          print('Is Sent: ${newMessage.isSent}');
          print('Sender ID: ${newMessage.senderId}');
          print('Receiver ID: ${newMessage.receiverId}');
          print('Timestamp: ${newMessage.timestamp}');
          // print('Recipient: ${newMessage.recipientName}');

        });

        // Scroll to the latest message
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      } else {
        print('Failed to send the message. Status code: ${response.statusCode}');
        _isSendingMessage = false;
      }
    } catch (e) {
      print('Error: $e');
      _isSendingMessage = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final messageProvider = Provider.of<MessageProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.myHr,
          style: const TextStyle(fontSize: 16.0),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: messageProvider.messages.length,
              itemBuilder: (context, index) {
                final message = messageProvider.messages[index];
                final isSender = message.senderId == staffId;
                final alignment = isSender ? Alignment.centerRight : Alignment.centerLeft;
                final bgColor = isSender ? Colors.green : Colors.white;

                return Align(
                  alignment: alignment,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 4.0,
                      horizontal: 8.0,
                    ),
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                      child: Text(
                        message.message,
                        style: const TextStyle(fontSize: 16.0),
                      ),
                    ),

                );
              },
            ),
          ),
          FutureBuilder<void>(
            future: _sendMessageFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              } else if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              } else {
                messageController.clear();
                return const SizedBox.shrink();
              }
            },
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: messageController,
                      decoration: const InputDecoration(
                        hintText: 'Type a message',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _sendMessageFuture = sendMessage();
                    });
                  },
                  icon: Icon(
                    Icons.send,
                    color: Theme.of(context).primaryColor,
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
