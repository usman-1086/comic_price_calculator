import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';

class AnalysisLoadingScreen extends StatefulWidget {
  final Uint8List imageBytes;

  const AnalysisLoadingScreen({super.key, required this.imageBytes});

  @override
  State<AnalysisLoadingScreen> createState() => _AnalysisLoadingScreenState();
}

class _AnalysisLoadingScreenState extends State<AnalysisLoadingScreen> {
  late Timer _timer;
  int _textIndex = 0;

  final List<String> _loadingMessages = [
    "Analyzing details and labels...",
    "Detecting comic book cover art...",
    "Searching issue variants databases...",
    "Matching historical appraisal metrics...",
    "Fetching current active eBay listings...",
    "Calculating collector condition grading...",
    "Finalizing market valuation report...",
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 2500), (timer) {
      if (mounted) {
        setState(() {
          _textIndex = (_textIndex + 1) % _loadingMessages.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: screenWidth * 0.65,
              height: screenHeight * 0.4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withOpacity(isLight ? 0.15 : 0.3),
                    blurRadius: 40,
                    spreadRadius: 5,
                  )
                ],
                image: DecorationImage(
                  image: MemoryImage(widget.imageBytes),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.05),

            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                backgroundColor: isLight ? Colors.black.withOpacity(0.05) : Colors.white.withOpacity(0.05),
              ),
            ),
            SizedBox(height: screenHeight * 0.03),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: Text(
                _loadingMessages[_textIndex],
                key: ValueKey<int>(_textIndex),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.colorScheme.onSurface.withOpacity(0.9),
                  fontSize: screenWidth * 0.042,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}