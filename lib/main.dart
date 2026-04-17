import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: Color(0xFF0F2A2A),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Secondary Numbers",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white70,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 16),

              phoneCard("+1 (555) 987-6543", "Home • Added 2mo ago"),

              phoneCard("+44 20 7123 4567", "Work • Unverified"),
            ],
          ),
        ),
      ),
    );
  }
}

Widget phoneCard(String number, String subtitle) {
  return Container(
    margin: EdgeInsets.only(bottom: 16),
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Color(0xFF1E3A3A),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.white.withOpacity(0.2),
          blurRadius: 8,
          spreadRadius: 1,
        ),
      ],
    ),
    child: Row(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.white10,
          child: Icon(Icons.phone, color: Colors.white70),
        ),
        SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                number,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4),
              Text(subtitle, style: TextStyle(color: Colors.white54)),
            ],
          ),
        ),

        Row(
          children: [
            Icon(Icons.edit, color: Colors.white70),
            SizedBox(width: 16),
            Icon(Icons.delete, color: Colors.white70),
          ],
        ),
      ],
    ),
  );
}
