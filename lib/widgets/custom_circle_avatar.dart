 import 'package:flutter/material.dart';

class CustomCircleAvatar extends StatelessWidget {
  final String avatar;
  const CustomCircleAvatar({super.key, required this.avatar});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      width: 48,
      decoration: const BoxDecoration(
        color: Colors.black,
        shape: BoxShape.circle,
      ),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Container(
              decoration: BoxDecoration(
                  image: DecorationImage(
                image: avatar == ''
                    ? const AssetImage('assets/images/default-avatar.jpg')
                        as ImageProvider
                    : NetworkImage(avatar),
              )),
            )),
    );
  }
}
