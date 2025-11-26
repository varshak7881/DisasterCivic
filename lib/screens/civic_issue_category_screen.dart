import 'package:flutter/material.dart';
import 'civic_issue_form.dart'; // Next screen

class CivicIssueCategoryScreen extends StatelessWidget {
  CivicIssueCategoryScreen({super.key});

  final List<Map<String, dynamic>> issues = [
    {"title": "Streetlight Not Working", "icon": Icons.lightbulb_outline},
    {"title": "Pothole on Road", "icon": Icons.alt_route},
    {"title": "Drainage Blockage", "icon": Icons.water_damage_outlined},
    {"title": "Garbage Issue", "icon": Icons.delete_outline},
    {"title": "Drinking Water Problem", "icon": Icons.water_drop_outlined},
    {"title": "Broken Footpath", "icon": Icons.directions_walk},
    {"title": "Sewage Overflow", "icon": Icons.sick_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Civic Issue"),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: issues.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue.shade100,
                  child: Icon(
                    issues[index]["icon"],
                    color: Colors.blue,
                  ),
                ),
                title: Text(
                  issues[index]["title"],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CivicIssueForm(
                        issueType: issues[index]["title"],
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
