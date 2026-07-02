import 'package:flutter/material.dart';

class ArticleDetailScreen extends StatelessWidget {
  final String title;
  final String imagePath;
  final List<String> contentSections;

  const ArticleDetailScreen({
    super.key,
    required this.title,
    required this.imagePath,
    required this.contentSections,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        children: [
          Stack(
            children: [

              Image.asset(
                  imagePath,
                fit: BoxFit.cover,
              ),

              Container(
                width: double.infinity,
                height: screenHeight * 0.33,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              Positioned(
                top: mediaQuery.padding.top + 10,
                left: screenWidth * 0.04,
                child: CircleAvatar(
                  backgroundColor: isLight ? Colors.white.withOpacity(0.7) : Colors.black.withOpacity(0.5),
                  child: IconButton(
                    icon: Icon(
                        Icons.arrow_back,
                        color: isLight ? Colors.black87 : Colors.white,
                        size: screenWidth * 0.05
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ],
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05,
                vertical: screenHeight * 0.02,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: theme.colorScheme.onSurface,
                      fontSize: screenWidth * 0.055,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  ...contentSections.map((text) {
                    final isTitleHeader = text.contains('\n\n');

                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: screenHeight * 0.01),
                      child: Text(
                        text,
                        style: TextStyle(
                          color: isTitleHeader
                              ? theme.colorScheme.onSurface
                              : (isLight ? Colors.black87 : Colors.grey[300]),
                          fontSize: isTitleHeader ? screenWidth * 0.044 : screenWidth * 0.038,
                          fontWeight: isTitleHeader ? FontWeight.bold : FontWeight.normal,
                          height: 1.6,
                        ),
                      ),
                    );
                  }),

                  SizedBox(height: screenHeight * 0.04),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}