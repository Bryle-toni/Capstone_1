import 'package:flutter/material.dart';
import 'package:pup_sight/Capstone-Prototype/Admin/moreadmin.dart';
import 'package:pup_sight/Capstone-Prototype/Admin/admin_dashboard.dart';

class AdminInfo extends StatefulWidget {
  const AdminInfo({super.key});

  @override
  State<AdminInfo> createState() => _AdminInfoState();
}

class _AdminInfoState extends State<AdminInfo> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 Main content like Instagram Settings
      body: ListView(
        children: [
          _buildSettingsItem(
            "Professors, Faculty and Staffs Information",
            Icons.person,
            const PFSInfoPage(),
          ),
          _buildSettingsItem(
            "Room and Offices Information",
            Icons.manage_accounts,
            const ROInfoPage(),
          ),
        ],
      ),

      // 🔹 Floating Action Button (Camera)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add camera functionality
        },
        shape: const CircleBorder(),
        backgroundColor: Colors.black,
        child: const Icon(Icons.camera_alt, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AdminDashboard(),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.location_on, color: Colors.black),
              onPressed: () => _onItemTapped(1),
            ),
            const SizedBox(width: 48), // space for FAB
            IconButton(
              icon: const Icon(Icons.article, color: Colors.black),
              onPressed: () {
                if (ModalRoute.of(context)?.settings.name != '/info') {
                  Navigator.pushReplacementNamed(context, '/info');
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.black),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AdminMorePage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Instagram-style settings row
  Widget _buildSettingsItem(String text, IconData icon, Widget page) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.black),
          title: Text(
            text,
            style: const TextStyle(fontSize: 16, color: Colors.black),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.black54,
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          },
        ),
        const Divider(height: 1, thickness: 0.5, color: Colors.grey),
      ],
    );
  }
}

// 🔹 Professors, Faculty, Staff Info Page
class PFSInfoPage extends StatefulWidget {
  const PFSInfoPage({super.key});

  @override
  State<PFSInfoPage> createState() => _PFSInfoPageState();
}

class _PFSInfoPageState extends State<PFSInfoPage> {
  final List<Map<String, String>> professors = [
    {
      "name": "Prof. Juan Dela Cruz",
      "dept": "IT Dept",
      "email": "juan@pup.edu.ph",
    },
    {
      "name": "Prof. Maria Santos",
      "dept": "Math Dept",
      "email": "maria@pup.edu.ph",
    },
    {
      "name": "Prof. Carlos Reyes",
      "dept": "Physics Dept",
      "email": "carlos@pup.edu.ph",
    },
    {
      "name": "Prof. Ana Dizon",
      "dept": "Biology Dept",
      "email": "ana@pup.edu.ph",
    },
    {
      "name": "Prof. Pedro Garcia",
      "dept": "History Dept",
      "email": "pedro@pup.edu.ph",
    },
    {
      "name": "Prof. Rosa Mendoza",
      "dept": "English Dept",
      "email": "rosa@pup.edu.ph",
    },
    {
      "name": "Prof. Jose Ramirez",
      "dept": "Chemistry Dept",
      "email": "jose@pup.edu.ph",
    },
    {
      "name": "Prof. Liza Aquino",
      "dept": "Philosophy Dept",
      "email": "liza@pup.edu.ph",
    },
    {
      "name": "Prof. Mark Villanueva",
      "dept": "PE Dept",
      "email": "mark@pup.edu.ph",
    },
    {
      "name": "Prof. Grace Lopez",
      "dept": "Business Dept",
      "email": "grace@pup.edu.ph",
    },
  ];

  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final filteredProfessors = professors
        .where(
          (prof) =>
              prof["name"]!.toLowerCase().contains(searchQuery.toLowerCase()) ||
              prof["dept"]!.toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Professors, Faculty and Staffs")),
      body: Column(
        children: [
          // 🔹 Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search professor...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: ExpansionPanelList.radio(
                expandedHeaderPadding: const EdgeInsets.symmetric(vertical: 4),
                children: filteredProfessors.map<ExpansionPanelRadio>((prof) {
                  return ExpansionPanelRadio(
                    value: prof["name"]!,
                    headerBuilder: (context, isExpanded) {
                      return ListTile(
                        leading: const Icon(Icons.person, color: Colors.blue),
                        title: Text(
                          prof["name"]!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      );
                    },
                    body: Column(
                      children: [
                        ListTile(title: Text("Department: ${prof["dept"]}")),
                        ListTile(title: Text("Email: ${prof["email"]}")),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 🔹 Rooms & Offices Info Page
class ROInfoPage extends StatefulWidget {
  const ROInfoPage({super.key});

  @override
  State<ROInfoPage> createState() => _ROInfoPageState();
}

class _ROInfoPageState extends State<ROInfoPage> {
  final List<Map<String, String>> rooms = [
    {
      "room": "Registrar’s Office",
      "floor": "Ground Floor",
      "desc": "Handles enrollment and records",
    },
    {
      "room": "Library",
      "floor": "2nd Floor",
      "desc": "Books, research, and study area",
    },
    {
      "room": "Computer Lab 1",
      "floor": "3rd Floor",
      "desc": "Programming and IT classes",
    },
    {
      "room": "Computer Lab 2",
      "floor": "3rd Floor",
      "desc": "Multimedia and design classes",
    },
    {
      "room": "Faculty Room",
      "floor": "2nd Floor",
      "desc": "Faculty consultation and meetings",
    },
    {
      "room": "Clinic",
      "floor": "Ground Floor",
      "desc": "Medical assistance for students",
    },
    {
      "room": "Guidance Office",
      "floor": "2nd Floor",
      "desc": "Student counseling services",
    },
    {
      "room": "Finance Office",
      "floor": "Ground Floor",
      "desc": "Payment and financial services",
    },
    {
      "room": "Dean’s Office",
      "floor": "2nd Floor",
      "desc": "College administration",
    },
    {
      "room": "Auditorium",
      "floor": "4th Floor",
      "desc": "Events and large gatherings",
    },
  ];

  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final filteredRooms = rooms
        .where(
          (room) =>
              room["room"]!.toLowerCase().contains(searchQuery.toLowerCase()) ||
              room["desc"]!.toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Rooms and Offices")),
      body: Column(
        children: [
          // 🔹 Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search room or office...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: ExpansionPanelList.radio(
                expandedHeaderPadding: const EdgeInsets.symmetric(vertical: 4),
                children: filteredRooms.map<ExpansionPanelRadio>((room) {
                  return ExpansionPanelRadio(
                    value: room["room"]!,
                    headerBuilder: (context, isExpanded) {
                      return ListTile(
                        leading: const Icon(
                          Icons.meeting_room,
                          color: Colors.green,
                        ),
                        title: Text(
                          room["room"]!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      );
                    },
                    body: Column(
                      children: [
                        ListTile(title: Text("Floor: ${room["floor"]}")),
                        ListTile(title: Text("Description: ${room["desc"]}")),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
