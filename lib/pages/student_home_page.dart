import 'package:flutter/material.dart';

class StudentHomePage extends StatelessWidget {
  final String studentId;
  StudentHomePage({required this.studentId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AttendEase - Student Home'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle_outline, size: 72, color: Colors.green),
            SizedBox(height: 12),
            Text('Welcome,', style: TextStyle(fontSize: 20)),
            SizedBox(height: 4),
            Text(studentId,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
