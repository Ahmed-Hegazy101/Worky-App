import 'package:flutter/material.dart';
import 'role_selection.dart';
import 'messages.dart';
import 'active_chat.dart';

void main() {
  runApp(const WorkYApp());
}

class WorkYApp extends StatelessWidget {
  const WorkYApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF3F5F9),
      ),
     // home: const WorkYRoleScreen(),
      // home: const MessagesScreen(),
      home: const ActiveChatScreen(),
    );
  }
}