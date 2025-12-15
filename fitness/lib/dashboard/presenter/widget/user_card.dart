import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final String name;
  final String thumbnail;
  final int notifications;
  const UserCard({
    super.key,
    required this.name,
    required this.notifications,
    required this.thumbnail,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF002222),
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(thumbnail),
            ),
            title: Text(
              DateTime.now().toString(),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.5),
                fontWeight: FontWeight.normal,
                fontSize: 12,
              ),
            ),
            subtitle: Text(
              'Hello, $name 👋',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
