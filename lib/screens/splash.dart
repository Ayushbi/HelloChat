import 'package:demo_app/screens/chatScreen.dart';
import 'package:demo_app/screens/navigation.dart';
import 'package:demo_app/screens/register.dart';
import 'package:demo_app/services/secure_storage.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class splashscreen extends StatefulWidget {
  const splashscreen({super.key});

  @override
  State<splashscreen> createState() => _splashscreenState();
}

class _splashscreenState extends State<splashscreen> {
  @override
  void login() async {
    await Future.delayed(Duration(seconds: 3));
    if (!mounted) return;
    String? token = await SecureStorage().getKey();
    if (!mounted) return;
    if (token != null && token.isNotEmpty) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Navigation()),
        (route) => false,
      );
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => register()),
        (route) => false,
      );
    }
  }

  void initState() {
    super.initState();
    login();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 70,
              child: Image.asset(
                "assets/main_logo.jpg",
                height: 150,
                width: 150,
              ),
            ),

            const SizedBox(height: 20),

            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
