import 'package:flutter/material.dart';
import 'package:my_app/User/moreuser.dart';
import 'package:my_app/User/user_dashboard.dart';

// ------------------ UserInfo Page with Search Bar ------------------

class UserInfo extends StatefulWidget {
  const UserInfo({super.key});

  @override
  State<UserInfo> createState() => _UserInfoState();
}

class _UserInfoState extends State<UserInfo> {
  String searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  // List of settings items with title, icon, and destination page
  final List<Map<String, dynamic>> settingsItems = [
    {
      "title": "Professors, Faculty and Staffs Information",
      "icon": Icons.person,
      "page": const PFSInfoPage(),
    },
    {
      "title": "Room and Offices Information",
      "icon": Icons.manage_accounts,
      "page": CampusSelectionPage(),
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Filter settings items based on search query (case insensitive)
    final filteredItems = settingsItems.where((item) {
      final title = item["title"] as String;
      return title.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("User  Info"),
        backgroundColor: Colors.yellow[700],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search settings...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            searchQuery = "";
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          // List of filtered settings items
          Expanded(
            child: ListView.separated(
              itemCount: filteredItems.length,
              separatorBuilder: (_, __) => const Divider(height: 1, thickness: 0.5),
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return ListTile(
                  leading: Icon(item["icon"] as IconData, color: Colors.black),
                  title: Text(
                    item["title"] as String,
                    style: const TextStyle(fontSize: 16, color: Colors.black),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black54),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => item["page"] as Widget),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add camera functionality
        },
        shape: const CircleBorder(),
        backgroundColor: Colors.black,
        child: const Icon(Icons.camera_alt, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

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
                  MaterialPageRoute(builder: (context) => const UserDashboard()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.location_on, color: Colors.black),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CampusSelectionPage()),
                );
              },
            ),
            const SizedBox(width: 48), // space for FAB
            IconButton(
              icon: const Icon(Icons.article, color: Colors.black),
              onPressed: () {
                // Add your navigation or functionality here if needed
              },
            ),
            IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.black),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UserMorePage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------ Professors, Faculty, Staff Info Page ------------------

class PFSInfoPage extends StatefulWidget {
  const PFSInfoPage({super.key});

  @override
  State<PFSInfoPage> createState() => _PFSInfoPageState();
}

class _PFSInfoPageState extends State<PFSInfoPage> {
  final List<Map<String, String>> professors = [
    {"name": "Prof. Juan Dela Cruz", "dept": "IT Dept", "email": "juan@pup.edu.ph"},
    {"name": "Prof. Maria Santos", "dept": "Math Dept", "email": "maria@pup.edu.ph"},
    {"name": "Prof. Carlos Reyes", "dept": "Physics Dept", "email": "carlos@pup.edu.ph"},
    {"name": "Prof. Ana Dizon", "dept": "Biology Dept", "email": "ana@pup.edu.ph"},
    {"name": "Prof. Pedro Garcia", "dept": "History Dept", "email": "pedro@pup.edu.ph"},
    {"name": "Prof. Rosa Mendoza", "dept": "English Dept", "email": "rosa@pup.edu.ph"},
    {"name": "Prof. Jose Ramirez", "dept": "Chemistry Dept", "email": "jose@pup.edu.ph"},
    {"name": "Prof. Liza Aquino", "dept": "Philosophy Dept", "email": "liza@pup.edu.ph"},
    {"name": "Prof. Mark Villanueva", "dept": "PE Dept", "email": "mark@pup.edu.ph"},
    {"name": "Prof. Grace Lopez", "dept": "Business Dept", "email": "grace@pup.edu.ph"},
  ];

  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final filteredProfessors = professors
        .where((prof) =>
            prof["name"]!.toLowerCase().contains(searchQuery.toLowerCase()) ||
            prof["dept"]!.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Professors, Faculty and Staffs")),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search professor...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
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
                        title: Text(prof["name"]!,
                            style: const TextStyle(fontWeight: FontWeight.bold)),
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

// ------------------ Campus Selection Page ------------------

class CampusSelectionPage extends StatelessWidget {
  final List<String> campuses = ["PUP MAIN", "PUP CITE"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Campus")),
      body: ListView.builder(
        itemCount: campuses.length,
        itemBuilder: (context, index) {
          final campus = campuses[index];
          return ListTile(
            title: Text(campus),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              if (campus == "PUP MAIN") {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => BuildingSelectionPage()),
                );
              } else if (campus == "PUP CITE") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => InfoPage(
                      campus: campus,
                      building: null,
                    ),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}

// ------------------ Building Selection Page ------------------

class BuildingSelectionPage extends StatelessWidget {
  final List<String> buildings = [
    "Building A",
    "Building B",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Building")),
      body: ListView.builder(
        itemCount: buildings.length,
        itemBuilder: (context, index) {
          final building = buildings[index];
          return ListTile(
            title: Text(building),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => InfoPage(
                    campus: "PUP MAIN",
                    building: building,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// ------------------ Info Page ------------------

class InfoPage extends StatelessWidget {
  final String campus;
  final String? building;

  InfoPage({required this.campus, this.building});

  // Example data, replace with your actual data source
  final Map<String, Map<String, String>> infoData = {
    "PUP CITE": {
      "floor": "2nd Floor",
      "desc": "PUP CITE main offices and rooms",
    },
    "Building A": {
      "floor": "1st Floor",
      "desc": "Building A rooms and offices",
    },
    "Building B": {
      "floor": "3rd Floor",
      "desc": "Building B rooms and offices",
    },
    "Building C": {
      "floor": "4th Floor",
      "desc": "Building C rooms and offices",
    },
  };

  @override
  Widget build(BuildContext context) {
    final key = building ?? campus;
    final info = infoData[key] ?? {"floor": "N/A", "desc": "No information available"};

    return Scaffold(
      appBar: AppBar(title: Text(building != null ? building! : campus)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Floor: ${info['floor']}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text("Description: ${info['desc']}", style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}