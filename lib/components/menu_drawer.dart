import 'package:flutter/material.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  final String avatarUrl =
      "https://images.unsplash.com/photo-1705069692809-43683f6e4baa?q=80&w=100&h=100&auto=format&fit=crop";

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.only(top: 32.0, left: 20, right: 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 5.0),
              child: Text("Menu", style: TextStyle(fontSize: 24)),
            ),
            ListTile(
              title: const Text('Devices'),
              onTap: () {},
              trailing: Icon(Icons.developer_board),
            ),
            ListTile(
              title: const Text('Account'),
              onTap: () {},
              trailing: Icon(Icons.person),
            ),
            ListTile(
              title: const Text('Help'),
              onTap: () {},
              trailing: Icon(Icons.help),
            ),
          ],
        ),
      ),
    );
  }
}
