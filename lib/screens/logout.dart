import 'package:flutter/material.dart';

class Logout extends StatefulWidget {
  const Logout({super.key});

  @override
  State<Logout> createState() => _Logout();
}

class _Logout extends State<Logout> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: ListView(
        children: const [
          Center(child: Text('Logout'),)
        ],
      ),
    );
  }
}