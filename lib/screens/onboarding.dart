import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/size_config.dart';
import 'package:flutter_application_1/screens/home_screen.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      backgroundColor: const Color(0xff3B4454),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              const Text(
                "SmartNest",
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),

              const SizedBox(height: 50),

              const Text(
                "Control\nEverything in\nOne Place",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 46,
                  fontWeight: FontWeight.w400,
                  height: 1.1,
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: Center(
                  child: Image.asset(
                    "assets/images/onboarding.avif",
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Container(
                height: 80,
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: Colors.white.withOpacity(.12),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 12),

                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.transparent,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {},
                      ),
                    ),

                    const SizedBox(width: 8),

                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow, color: Colors.black),
                    ),

                    const Spacer(),

                    const Text(
                      "Start",
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),

                    const Spacer(),

                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => HomeScreen()),
                        );
                      },
                      icon: const Icon(
                        Icons.keyboard_double_arrow_right,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 20),
                  ],
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
