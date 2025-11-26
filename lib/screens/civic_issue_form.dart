import 'dart:io';
import 'package:flutter/material.dart';
import 'camera_screen.dart';

class CivicIssueForm extends StatefulWidget {
  final String issueType;

  const CivicIssueForm({super.key, required this.issueType});

  @override
  State<CivicIssueForm> createState() => _CivicIssueFormState();
}

class _CivicIssueFormState extends State<CivicIssueForm> {
  final TextEditingController descriptionController = TextEditingController();

  File? issuePhoto;

  // Capture Civic Issue Photo
  Future<void> pickIssuePhoto() async {
    var result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CameraScreen()),
    );

    if (result != null) {
      setState(() {
        issuePhoto = File(result["imagePath"]);
      });
    }
  }

  // Submit civic complaint
  void submitForm() {
    if (issuePhoto == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please capture the issue photo!")),
      );
      return;
    }

    if (descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter description!")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Civic Issue Submitted Successfully!")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.issueType} Report"),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ISSUE PHOTO
            const Text(
              "1. Capture Issue Photo",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            issuePhoto == null
                ? Container(
                    width: double.infinity,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        "No Image Captured",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      issuePhoto!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: pickIssuePhoto,
              icon: const Icon(Icons.camera_alt),
              label: const Text("Capture Issue Photo"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
              ),
            ),

            const SizedBox(height: 25),

            // DESCRIPTION FIELD
            const Text(
              "2. Issue Description",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Describe the issue (example: streetlight not working, drainage overflow, etc)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // SUBMIT BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                child: const Text(
                  "Submit Issue",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
