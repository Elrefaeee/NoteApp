import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/resources/AppColor.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _register() async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: _emailController.text,
        password: _passwordController.text,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration successful')),
      );
      Navigator.pop(context); // Go back to Home after registration
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Registration failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: SingleChildScrollView( // Make the body scrollable
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Center the column vertically
          children: <Widget>[
            SizedBox(
              width: 200, // Set the desired width of the image
              child: Image.asset('lib/resources/images/flash.png'),
            ),
            SizedBox(height: 30),
            // Email TextField styled as a button
            Container(
              width: double.infinity, // Full width
              decoration: BoxDecoration(
                border: Border.all(color: AppColor().primaryColor), // Set your desired outline color
                borderRadius: BorderRadius.circular(40.0), // Rounded corners
                color: Colors.white, // Background color
              ),
              child: TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Enter your email',
                  border: InputBorder.none, // Remove default border
                  contentPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0), // Adjust padding
                ),
              ),
            ),
            const SizedBox(height: 20), // Space between TextFields
            // Password TextField styled as a button
            Container(
              width: double.infinity, // Full width
              decoration: BoxDecoration(
                border: Border.all(color: AppColor().primaryColor), // Set your desired outline color
                borderRadius: BorderRadius.circular(40.0), // Rounded corners
                color: Colors.white, // Background color
              ),
              child: TextField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Enter your password',
                  border: InputBorder.none, // Remove default border
                  contentPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0), // Adjust padding
                ),
                obscureText: true,
              ),
            ),
            const SizedBox(height: 20), // Space between TextFields and button
            SizedBox(
              width: 350,
              height: 45,
              child: ElevatedButton(
                onPressed: _register, // Call the _register function
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor().secondaryColor,
                  elevation: 7,
                  shadowColor: Colors.black,
                ),
                child: Text(
                  'Register',
                  style: TextStyle(color: AppColor().btnColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
