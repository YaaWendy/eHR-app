import 'package:flutter/material.dart';

class SkillPage extends StatefulWidget {
  const SkillPage({Key? key}) : super(key: key);

  @override
  State<SkillPage> createState() => _SkillPageState();
}

class _SkillPageState extends State<SkillPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFffffff),
      resizeToAvoidBottomInset : false,
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Text('Skill', style: TextStyle(fontSize: 16), ),
        centerTitle: true,
        elevation: 0,
      ),
    );
  }
}
