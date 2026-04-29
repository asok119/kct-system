import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomePage extends StatelessWidget {

  void startWork() async {
    await FirebaseFirestore.instance.collection('events').add({
      'user': FirebaseAuth.instance.currentUser!.email,
      'type': '출근',
      'time': DateTime.now(),
    });
  }

  void endWork() async {
    await FirebaseFirestore.instance.collection('events').add({
      'user': FirebaseAuth.instance.currentUser!.email,
      'type': '퇴근',
      'time': DateTime.now(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("근태 시스템")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: startWork,
              child: Text("근무 시작"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: endWork,
              child: Text("근무 종료"),
            ),
          ],
        ),
      ),
    );
  }
}