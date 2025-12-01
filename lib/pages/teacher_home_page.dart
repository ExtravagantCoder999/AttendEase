import 'package:flutter/material.dart';
import '../pages/models/class_info.dart';
import 'class_page.dart';
import 'login_choice_page.dart';

class TeacherHomePage extends StatelessWidget {
  final String teacherId;
  TeacherHomePage({required this.teacherId});

  final List<ClassInfo> classes = [
    ClassInfo(
        section: "BSIT 2A",
        subject: "Mobile Development",
        room: "Room 204",
        time: "10:00 AM - 11:30 AM",
        present: 32,
        absent: 5,
        excused: 3),
    ClassInfo(
        section: "BSIT 1C",
        subject: "Computer Programming",
        room: "Room 101",
        time: "1:00 PM - 2:30 PM",
        present: 28,
        absent: 4,
        excused: 2),
    ClassInfo(
        section: "BSIT 3A",
        subject: "Cybersecurity",
        room: "Room 307",
        time: "3:00 PM - 4:30 PM",
        present: 30,
        absent: 3,
        excused: 1),
    ClassInfo(
        section: "BSIT 2B",
        subject: "Data Structures",
        room: "Room 210",
        time: "4:30 PM - 6:00 PM",
        present: 26,
        absent: 6,
        excused: 0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Teacher Dashboard"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginChoicePage()),
                (route) => false,
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("Hello, $teacherId",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          SizedBox(height: 18),
          Text("Current Class",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              final c = classes[0];
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>
                        ClassPage(classInfo: c, teacherId: teacherId)),
              );
            },
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(Icons.class_, size: 48, color: Colors.indigo),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("${classes[0].section} - ${classes[0].subject}",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            SizedBox(height: 6),
                            Text("${classes[0].room} • ${classes[0].time}"),
                          ]),
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 24),
          Text("Your Next Classes",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Column(
            children: classes
                .map((c) => InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) =>
                                  ClassPage(classInfo: c, teacherId: teacherId)),
                        );
                      },
                      child: Card(
                        child: ListTile(
                          leading: Icon(Icons.book, color: Colors.indigo),
                          title: Text("${c.section} - ${c.subject}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text("${c.time} • ${c.room}"),
                          trailing: Icon(Icons.chevron_right),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ]),
      ),
    );
  }
}
