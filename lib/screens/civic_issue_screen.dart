import 'package:flutter/material.dart';
import 'civic_issue_form.dart';

class CivicIssueScreen extends StatelessWidget {
  const CivicIssueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Civic Issues"),
        backgroundColor: Colors.indigo,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildIssueTile(context, "Streetlight Not Working", Icons.lightbulb_outline),
          buildIssueTile(context, "Drainage Problem", Icons.water_damage),
          buildIssueTile(context, "Pothole on Road", Icons.construction),
          buildIssueTile(context, "Garbage Overflow", Icons.delete),
          buildIssueTile(context, "Drinking Water Problem", Icons.water),
          buildIssueTile(context, "Road Damage", Icons.road),
        ],
      ),
    );
  }

  Widget buildIssueTile(BuildContext context, String title, IconData icon) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.indigo, size: 35),
        title: Text(title, style: const TextStyle(fontSize: 18)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CivicIssueForm(issueType: title),
            ),
          );
        },
      ),
    );
  }
}
