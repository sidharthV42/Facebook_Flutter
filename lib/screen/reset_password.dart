import 'package:flutter/material.dart';
import 'login_screen.dart';

class ResetPassword extends StatefulWidget {
  ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final set_key = GlobalKey<FormState>();
  bool isClickEnter = true;
  bool isClickConform = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Form(
          key: set_key, // Attach the key here
          child: Column(
            spacing: 15,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "facebook",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              // New Password field
              TextFormField(
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "New Password is required";
                  }
                  return null; //  Must return null when valid
                },
                obscureText: isClickEnter,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  hintText: "Enter New Password",
                  prefixIcon: Icon(Icons.lock_outline_rounded),
                  prefixIconColor: Colors.blue,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isClickEnter = !isClickEnter;
                      });
                    },
                    icon: Icon(isClickEnter
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined),
                  ),
                  suffixIconColor: Colors.blue,
                  hintStyle: TextStyle(color: Colors.blue),
                ),
              ),

              // Confirm Password field
              TextFormField(
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "Confirm Password is required";
                  }
                  return null; //  Must return null when valid
                },
                obscureText: isClickConform,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  hintText: "Confirm Password",
                  hintStyle: TextStyle(color: Colors.blue),
                  prefixIcon: Icon(Icons.security_outlined),
                  prefixIconColor: Colors.blue,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isClickConform = !isClickConform;
                      });
                    },
                    icon: Icon(isClickConform
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined),
                  ),
                  suffixIconColor: Colors.blue,
                ),
              ),

              // Submit button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (set_key.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginScreen(),
                        ),
                      );
                    }
                  },
                  child: Text("Set Password"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
