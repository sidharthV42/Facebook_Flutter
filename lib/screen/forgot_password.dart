import 'package:flutter/material.dart';
import 'package:flutter_01/screen/reset_password.dart';

class ForgotPassword extends StatelessWidget {
  ForgotPassword({super.key});

  final emailFormKey = GlobalKey<FormState>();
  final otpFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          spacing: 15,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Forgot Password? :(",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            // Email Form
            Form(
              key: emailFormKey,
              child: TextFormField(
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "Email is required";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  hintText: "Email",
                  hintStyle: TextStyle(color: Colors.blue),
                  prefixIcon: Icon(Icons.email_outlined),
                  prefixIconColor: Colors.blue,
                ),
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (emailFormKey.currentState!.validate()) {
                    // Send OTP logic here
                  }
                },
                child: Text("Send OTP"),
              ),
            ),

            // OTP Form
            Form(
              key: otpFormKey,
              child: TextFormField(
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "OTP is required";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  hintText: "Enter OTP",
                  hintStyle: TextStyle(color: Colors.blue),
                  prefixIcon: Icon(Icons.security_outlined),
                  prefixIconColor: Colors.blue,
                ),
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  // ✅ Validate BOTH forms before navigating
                  if (emailFormKey.currentState!.validate() &&
                      otpFormKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResetPassword(),
                      ),
                    );
                  }
                },
                child: Text("Submit"),
              ),
            ),

            Row(
              children: [
                Text("Didn't get OTP?", style: TextStyle(color: Colors.blue)),
                TextButton(
                  onPressed: () {},
                  child: Text("Resend OTP",
                      style: TextStyle(color: Colors.blueGrey)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
