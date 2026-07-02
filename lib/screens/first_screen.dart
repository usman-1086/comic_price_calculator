import 'package:comic_price/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';
import '../utils/custom_button.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: height * 0.03),

                CircleAvatar(
                  backgroundColor: theme.brightness == Brightness.light
                      ? Colors.grey.shade200
                      : Colors.grey.shade900,
                  radius: 28,
                  child: Icon(
                    Icons.menu_book_outlined,
                    color: theme.colorScheme.primary,
                    size: 28,
                  ),
                ),

                SizedBox(height: height * 0.03),

                Text(
                  "Know what your \n comic is worth",
                  style: TextStyle(
                    color: theme.colorScheme.onSurface,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: height * 0.015),

                Text(
                  "Scan and get real market price instantly",
                  style: TextStyle(
                    color: theme.brightness == Brightness.light
                        ? Colors.black54
                        : Colors.grey.shade600,
                  ),
                ),

                SizedBox(height: height * 0.03),

                Image.asset(
                  "assets/images/first.png",
                  height: 450,
                  fit: BoxFit.cover,
                ),

                const Spacer(),

                CustomButton(
                  height: height * 0.06,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const OnboardingScreen(),
                      ),
                    );
                  },
                  title: 'Get Started',
                ),

                SizedBox(height: height * 0.015),
              ],
            ),
          ),
        ),
      ),
    );
  }
}