import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/size_config.dart';
import 'package:flutter_application_1/screens/signin.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      backgroundColor: const Color(0xFF2E7D32),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 140,
              width: 140,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.shopping_basket,
                color: Color(0xFF2E7D32),
                size: 80,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "FreshMart",
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Fresh Grocery Delivered",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),

            const SizedBox(height: 60),

            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
