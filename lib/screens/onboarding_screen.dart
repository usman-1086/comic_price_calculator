import 'package:comic_price/screens/paywall_screen.dart';
import 'package:flutter/material.dart';

import '../utils/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "title": "Scan Comics Books instantly",
      "subtitle": "Instantly identify any comic book with our AI \n Scanner",
      "image": "assets/images/onboarding1.png",
    },
    {
      "title": "View Price & Details",
      "subtitle": "Get comprehensive information including rarity, \n grading and real-time market price from eBay ",
      "image": "assets/images/onboarding2.png",
    },
    {
      "title": "Manage Your Collection",
      "subtitle": "Save and organize your comics in one place. Track \n your collection value and scan history",
      "image": "assets/images/onboarding3.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemCount: pages.length,
                  itemBuilder: (context, index) {
                    final page = pages[index];

                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: height * 0.02),

                        Text(
                          page["title"]!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),

                        const Spacer(flex: 1),

                        Image.asset(
                          page["image"]!,
                          height: 450,
                          fit: BoxFit.cover,
                        ),

                        const Spacer(flex: 1),

                        Text(
                          page["subtitle"]!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: theme.brightness == Brightness.light
                                ? Colors.black54
                                : Colors.grey.shade400,
                            height: 1.5,
                          ),
                        ),

                        SizedBox(height: height * 0.02),
                      ],
                    );
                  },
                ),
              ),

              _buildDots(theme),

              SizedBox(height: height * 0.02),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                child: CustomButton(
                  title: currentIndex == pages.length - 1 ? "Continue" : "Next",
                  onTap: () {
                    if (currentIndex == pages.length - 1) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PaywallScreen(),
                        ),
                      );
                    } else {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    }
                  },
                  height: height * 0.06,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDots(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        pages.length,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: currentIndex == index ? 20 : 8,
          decoration: BoxDecoration(
            color: currentIndex == index
                ? theme.colorScheme.primary
                : (theme.brightness == Brightness.light ? Colors.grey[400] : Colors.grey[700]),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}