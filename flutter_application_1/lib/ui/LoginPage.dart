import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/resources/AppColor.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _login() async {
  try {
    debugPrint("Attempting to log in with email: ${_emailController.text}");
    
    UserCredential userCredential = await _auth.signInWithEmailAndPassword(
      email: _emailController.text,
      password: _passwordController.text,
    );
    
    if (userCredential.user != null) {
      debugPrint("Login successful! Navigating to ChatPage...");
      
      // Navigate to ChatPage after successful login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ChatPage()),
      );
    } else {
      debugPrint("UserCredential user is null");
    }
  } catch (e) {
    debugPrint("Login failed: $e");
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Login failed: $e')),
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
            const SizedBox(height: 30),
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
                onPressed: _login, // Call the _login function
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor().primaryColor,
                  elevation: 7,
                  shadowColor: Colors.black,
                ),
                child: Text(
                  'Login',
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

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Page'),
      ),
      body: const Center(
        child: Text('Welcome to the chat!'),
      ),
    );
  }
}
