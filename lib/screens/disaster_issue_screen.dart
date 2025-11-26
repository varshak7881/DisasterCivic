import 'package:flutter/material.dart';
import 'disaster_issue_form.dart';

class DisasterIssueScreen extends StatelessWidget {
  DisasterIssueScreen({super.key});

  final List<Map<String, dynamic>> disasterIssues = [
    {"title": "Flood Damage", "icon": Icons.water_damage_outlined},
    {"title": "Tree Fall on Property", "icon": Icons.nature},
    {"title": "House Roof Damage", "icon": Icons.home_repair_service},
    {"title": "Crop Damage", "icon": Icons.agriculture},
    {"title": "Electric Pole Damage", "icon": Icons.bolt},
    {"title": "Road Collapse", "icon": Icons.alt_route_sharp},
    {"title": "Shop / Small Business Damage", "icon": Icons.storefront},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2F4F7),
      appBar: AppBar(
        title: Text("Disaster Issue"),
        backgroundColor: Colors.red,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.builder(
          itemCount: disasterIssues.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.red.shade100,
                  child: Icon(disasterIssues[index]["icon"],
                      color: Colors.red),
                ),
                title: Text(
                  disasterIssues[index]["title"],
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DisasterIssueForm(
                        issueType: disasterIssues[index]["title"],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
