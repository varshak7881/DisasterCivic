import 'package:flutter/material.dart';
import 'signup_screen.dart';

class OtpScreen extends StatefulWidget {
  final String phone;
  const OtpScreen({super.key, required this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  List<TextEditingController> controllers =
      List.generate(6, (_) => TextEditingController());

  FocusNode f1 = FocusNode();
  FocusNode f2 = FocusNode();
  FocusNode f3 = FocusNode();
  FocusNode f4 = FocusNode();
  FocusNode f5 = FocusNode();
  FocusNode f6 = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Verify OTP"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),

            Text(
              "OTP sent to +91 ${widget.phone}",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                otpBox(controller: controllers[0], currentNode: f1, nextNode: f2),
                otpBox(controller: controllers[1], currentNode: f2, nextNode: f3),
                otpBox(controller: controllers[2], currentNode: f3, nextNode: f4),
                otpBox(controller: controllers[3], currentNode: f4, nextNode: f5),
                otpBox(controller: controllers[4], currentNode: f5, nextNode: f6),
                otpBox(controller: controllers[5], currentNode: f6, nextNode: null),
              ],
            ),

            SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  String otp = controllers.map((e) => e.text).join("");

                  if (otp.length != 6) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Enter complete 6 digit OTP")),
                    );
                    return;
                  }

                  // For now, assume OTP is correct → go to Signup Screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SignupScreen(phone: widget.phone),
                    ),
                  );
                },
                child: Text(
                  "Verify OTP",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget otpBox({
    required TextEditingController controller,
    required FocusNode currentNode,
    required FocusNode? nextNode,
  }) {
    return SizedBox(
      width: 40,
      child: TextField(
        controller: controller,
        focusNode: currentNode,
        onChanged: (value) {
          if (value.length == 1 && nextNode != null) {
            FocusScope.of(context).requestFocus(nextNode);
          }
        },
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        decoration: InputDecoration(
          counterText: "",
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
