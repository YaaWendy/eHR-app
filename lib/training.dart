import 'package:flutter/material.dart';

class Training extends StatefulWidget {
  const Training({Key? key}) : super(key: key);

  @override
  State<Training> createState() => _TrainingState();
}

class _TrainingState extends State<Training> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFffffff),
      resizeToAvoidBottomInset : false,
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Text('Training'),
      ),
    );
  }
}
