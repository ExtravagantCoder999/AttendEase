import 'package:flutter/material.dart';
import 'student_login_page.dart';
import 'teacher_login_page.dart';

class LoginChoicePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.event_available, size: 80, color: Colors.indigo),
                SizedBox(height: 8),
                Text('AttendEase',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    child: Text('Student Login'),
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => StudentLoginPage())),
                  ),
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton(
                    child: Text('Teacher Login'),
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => TeacherLoginPage())),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
