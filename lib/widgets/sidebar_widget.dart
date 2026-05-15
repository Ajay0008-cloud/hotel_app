import 'package:flutter/material.dart';

class SidebarWidget extends StatelessWidget {
  const SidebarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: const [
          DrawerHeader(child: Text("Menu")),
          ListTile(title: Text("Dashboard")),
          ListTile(title: Text("Settings")),
        ],
      ),
    );
  }
}
