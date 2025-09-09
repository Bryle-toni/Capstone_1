import 'package:flutter/material.dart';
import 'package:pup_sight/Capstone-Prototype/User/moreuser.dart';
import 'package:pup_sight/Capstone-Prototype/User/user_dashboard.dart';
import 'package:pup_sight/Capstone-Prototype/User/user_pfsinfo.dart';
import 'package:pup_sight/Capstone-Prototype/User/user_buildinga.dart';
import 'package:pup_sight/Capstone-Prototype/User/user_buildingb.dart';
import 'package:pup_sight/Capstone-Prototype/User/user_cite.dart';

class UserInfo extends StatefulWidget {
  const UserInfo({super.key});

  @override
  State<UserInfo> createState() => _UserInfoState();
}

class _UserInfoState extends State<UserInfo> {
  String searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> settingsItems = [
    {
      "title": "Professors, Faculty and Staffs Information",
      "icon": Icons.person,
      "page": const PFSInfoPage(),
    },
    {
      "title": "Room and Offices Information",
      "icon": Icons.manage_accounts,
      "page": const CampusSelectionPage(), // 🔹 keep navigation here
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = settingsItems.where((item) {
      final title = item["title"] as String;
      return title.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("User Info"),
        backgroundColor: Colors.yellow[700],
      ),
      body: Column(
        children: [
          // 🔹 Search bar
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

          // 🔹 Settings list
          Expanded(
            child: ListView.separated(
              itemCount: filteredItems.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, thickness: 0.5),
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return ListTile(
                  leading: Icon(item["icon"] as IconData, color: Colors.black),
                  title: Text(
                    item["title"] as String,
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
                      MaterialPageRoute(
                        builder: (context) => item["page"] as Widget,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      // 🔹 Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},

        shape: const CircleBorder(),
        backgroundColor: Colors.black,
        child: const Icon(Icons.camera_alt, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // 🔹 Persistent Bottom Navigation Bar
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
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UserDashboard(),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.location_on, color: Colors.black),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CampusSelectionPage(),
                  ),
                );
              },
            ),
            const SizedBox(width: 48), // space for FAB
            IconButton(
              icon: const Icon(Icons.article, color: Colors.black),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const UserInfo()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.black),
              onPressed: () {
                Navigator.pushReplacement(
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

// ------------------ Campus Selection Page ------------------
class CampusSelectionPage extends StatefulWidget {
  const CampusSelectionPage({super.key});

  @override
  State<CampusSelectionPage> createState() => _CampusSelectionPageState();
}

class _CampusSelectionPageState extends State<CampusSelectionPage> {
  String? selectedCampus;
  String? selectedBuilding;

  final List<String> campuses = ["PUP MAIN", "PUP CITE"];
  final Map<String, List<String>> buildings = {
    "PUP MAIN": ["Building A", "Building B"],
    "PUP CITE": [],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Campus")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Campus Dropdown
            DropdownButtonFormField<String>(
              value: selectedCampus,
              decoration: const InputDecoration(
                labelText: "Select Campus",
                border: OutlineInputBorder(),
              ),
              items: campuses.map((campus) {
                return DropdownMenuItem(value: campus, child: Text(campus));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCampus = value;
                  selectedBuilding = null;
                });
              },
            ),
            const SizedBox(height: 20),

            // 🔹 Building Dropdown
            if (selectedCampus == "PUP MAIN")
              DropdownButtonFormField<String>(
                value: selectedBuilding,
                decoration: const InputDecoration(
                  labelText: "Select Building",
                  border: OutlineInputBorder(),
                ),
                items: buildings["PUP MAIN"]!.map((building) {
                  return DropdownMenuItem(
                    value: building,
                    child: Text(building),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedBuilding = value;
                  });

                  if (value == "Building A") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BuildingAPage()),
                    );
                  } else if (value == "Building B") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BuildingBPage()),
                    );
                  }
                },
              ),

            if (selectedCampus == "PUP CITE")
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CiteBuildingPage()),
                  );
                },
                child: const Text("Go to PUP CITE"),
              ),
          ],
        ),
      ),

      // 🔹 Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: const CircleBorder(),
        backgroundColor: Colors.black,
        child: const Icon(Icons.camera_alt, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // 🔹 Persistent Bottom Navigation Bar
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
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UserDashboard(),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.location_on, color: Colors.black),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CampusSelectionPage(),
                  ),
                );
              },
            ),
            const SizedBox(width: 48),
            IconButton(
              icon: const Icon(Icons.article, color: Colors.black),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const UserInfo()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.black),
              onPressed: () {
                Navigator.pushReplacement(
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
