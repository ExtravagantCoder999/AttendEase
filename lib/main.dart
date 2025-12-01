import 'package:flutter/material.dart';

// Import all separated pages
import 'pages/login_choice_page.dart';

void main() {
  runApp(AttendEaseApp());
}

class AttendEaseApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AttendEase',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: LoginChoicePage(), // Start with login choice page
    );
  }
}
