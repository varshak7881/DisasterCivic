import 'package:flutter/material.dart';
import 'civic_issue_category_screen.dart';
import 'disaster_issue_screen.dart';

class HomeScreen extends StatelessWidget {
  final String name;

  const HomeScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2F4F7),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 0,
        title: Text("Welcome, $name"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Report an Issue",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            SizedBox(height: 25),

            // CIVIC ISSUE CARD
            buildOptionCard(
              context,
              icon: Icons.location_city,
              title: "Civic Issue",
              description: "Streetlight, drainage, potholes & others",
              color: Colors.blue.shade50,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CivicIssueCategoryScreen()),
                );
              },
            ),

            SizedBox(height: 20),

            // DISASTER ISSUE CARD
            buildOptionCard(
              context,
              icon: Icons.warning_amber_rounded,
              title: "Disaster Issue",
              description: "Floods, land damage, storms, tree fall",
              color: Colors.red.shade50,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DisasterIssueScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildOptionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 1,
              blurRadius: 5,
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 45, color: Colors.indigo),

            SizedBox(width: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                ],
              ),
            ),

            Icon(Icons.arrow_forward_ios, size: 20, color: Colors.black45),
          ],
        ),
      ),
    );
  }
}
