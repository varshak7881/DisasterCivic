import 'package:flutter/material.dart';
import 'login_screen.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.language, size: 80, color: Colors.indigo),

              SizedBox(height: 20),

              Text(
                "Select Your Language",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),

              SizedBox(height: 40),

              buildLanguageButton(context, "English"),
              buildLanguageButton(context, "ಕನ್ನಡ (Kannada)"),
              buildLanguageButton(context, "हिन्दी (Hindi)"),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLanguageButton(BuildContext context, String lang) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 14),
          backgroundColor: Colors.indigo,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => LoginScreen(language: lang)),
          );
        },
        child: Text(
          lang,
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }
}
