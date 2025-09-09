import 'package:flutter/material.dart';
import 'package:pup_sight/Capstone-Prototype/User/user_info.dart';
import 'package:pup_sight/Capstone-Prototype/User/moreuser.dart';

class RoomDetailPage extends StatelessWidget {
  final String roomName;
  final String building;

  const RoomDetailPage({
    super.key,
    required this.roomName,
    required this.building,
  });

  @override
  Widget build(BuildContext context) {
    final dummyData = {
      "A101": "Computer Lab - Capacity: 40",
      "A102": "Faculty Office",
      "A103": "Classroom - Capacity: 30",
      "A104": "Library",
      "A105": "Storage",
      "B101": "Physics Lab",
      "B102": "Chemistry Lab",
      "B103": "Math Room",
      "B104": "Dean’s Office",
      "B105": "Lounge",
      "AVR": "Audio Visual Room",
    };

    final details = dummyData[roomName] ?? "General Classroom - Capacity: 30";

    return Scaffold(
      appBar: AppBar(title: Text("Room: $roomName")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          "Building $building - $roomName\n\nDescription: $details",
          style: const TextStyle(fontSize: 18),
        ),
      ),

      // 🔹 Bottom Navigation Bar with notch
      bottomNavigationBar: BottomAppBar(
        color: Colors.yellow,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home, color: Colors.black),
              onPressed: () {
                if (ModalRoute.of(context)?.settings.name != '/home') {
                  Navigator.pushReplacementNamed(context, '/home');
                }
              },
            ),
            const SizedBox(width: 48),
            IconButton(
              icon: const Icon(Icons.article, color: Colors.black),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UserInfo()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.black),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UserInfo()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
