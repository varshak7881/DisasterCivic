import 'dart:io';
import 'package:flutter/material.dart';
import 'camera_screen.dart';

class DisasterIssueForm extends StatefulWidget {
  final String issueType;

  const DisasterIssueForm({super.key, required this.issueType});

  @override
  State<DisasterIssueForm> createState() => _DisasterIssueFormState();
}

class _DisasterIssueFormState extends State<DisasterIssueForm> {
  final TextEditingController descriptionController = TextEditingController();

  File? damagePhoto;
  List<File> uploadedDocs = [];

  // Pick Damage Photo Using Camera
  Future<void> pickDamagePhoto() async {
    var result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CameraScreen()),
    );

    if (result != null) {
      setState(() {
        damagePhoto = File(result["imagePath"]);
      });
    }
  }

  // Capture Document Photo Using Camera
  Future<void> pickDocumentPhoto() async {
    var result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CameraScreen()),
    );

    if (result != null) {
      setState(() {
        uploadedDocs.add(File(result["imagePath"]));
      });
    }
  }

  void submitForm() {
    if (damagePhoto == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please capture damage photo!")),
      );
      return;
    }

    if (uploadedDocs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please upload required documents!")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Issue Submitted Successfully!")),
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
            // DAMAGE PHOTO
            const Text(
              "1. Capture Damage Photo",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            damagePhoto == null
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
                      damagePhoto!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: pickDamagePhoto,
              icon: const Icon(Icons.camera_alt),
              label: const Text("Capture Damage Photo"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
              ),
            ),

            const SizedBox(height: 25),

            // DOCUMENT UPLOAD SECTION
            const Text(
              "2. Upload Required Documents",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),
            const Text(
              "Upload: Land Proof, Aadhar, Ration Card, ID Proof, etc.",
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: pickDocumentPhoto,
              icon: const Icon(Icons.document_scanner),
              label: const Text("Capture Document Photo"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
            ),

            const SizedBox(height: 15),

            // SHOW UPLOADED DOCUMENT IMAGES
            if (uploadedDocs.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: uploadedDocs.map((file) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        file,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                }).toList(),
              ),

            const SizedBox(height: 25),

            // DESCRIPTION
            const Text(
              "3. Description",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Describe the damage and situation...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                child: const Text(
                  "Submit Report",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
