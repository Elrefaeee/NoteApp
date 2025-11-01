import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/resources/AppColor.dart';
import 'package:flutter_application_1/ui/RegisterPage.dart';
import 'package:flutter_application_1/ui/LoginPage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize Firebase
    await Firebase.initializeApp(
      options: Platform.isAndroid
          ? const FirebaseOptions(
              apiKey: 'AIzaSyCYthCqgZaVy7oSwKSZeKNYEM2_5_hRmWM',
              appId: '1:755061288482:android:d025952c750f0b4084a47b',
              messagingSenderId: '755061288482',
              projectId: 'flashchat-48919',
            )
          : const FirebaseOptions(
              apiKey: 'AIzaSyD2vwZG54KQWXLtKpUErb7_jUt8_8Bp0Z4',
              appId: '1:755061288482:ios:88ba62ce33651f1184a47b',
              messagingSenderId: '755061288482',
              projectId: 'flashchat-48919',
              iosBundleId: 'com.example.flutterApplication1'
            ),
    );
  } catch (e) {
    print("Firebase initialization failed: $e");
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Firebase Auth',
      theme: ThemeData(
        primaryColor: Colors.blue,
      ),
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Row with image and text
            Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 50, // Set the desired width of the image
                  height: 50,
                  child: Image.asset('lib/resources/images/flash.png'),
                ),
                const SizedBox(width: 8), // Add spacing between the image and text
                const Text(
                  'Flash Chat_',style:TextStyle(fontSize: 45,fontWeight: FontWeight.bold),
                ),
              ],
            ),
            ),
            const SizedBox(height: 50), // Space between the row and buttons
            // Log in button
            SizedBox(
              width: 350,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor().primaryColor,
                  elevation: 7,
                  shadowColor: Colors.black,
                ),
                child: Text(
                  'Log in',
                  style: TextStyle(color: AppColor().btnColor),
                ),
              ),
            ),
            const SizedBox(height: 30), // Space between the buttons
            // Register button
            SizedBox(
              width: 350,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RegisterPage()),
                  );
                },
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

