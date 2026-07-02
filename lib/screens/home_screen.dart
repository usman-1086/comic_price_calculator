import 'dart:typed_data';
import 'package:comic_price/screens/scan_result_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/scan/scan_bloc.dart';
import '../bloc/scan/scan_state.dart';
import '../main.dart';
import 'scan_screen.dart';
import 'paywall_screen.dart';
import 'article_detail_screen.dart';

class HomeScreen extends StatefulWidget {

  final VoidCallback? onThemeToggle;
  final ThemeMode? currentThemeMode;

  const HomeScreen({super.key, this.onThemeToggle, this.currentThemeMode});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {


    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildHomeBody(context, screenWidth, screenHeight, mediaQuery.padding.top, theme, isLight),

          const Center(child: CircularProgressIndicator(color: Color(0xFF2F80ED))),

          _buildCollectionBody(context, screenWidth, mediaQuery.padding.top, theme, isLight),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: isLight ? Colors.white : const Color(0xFF141414),
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: isLight ? Colors.grey.shade500 : Colors.grey,
        currentIndex: _currentIndex,
        elevation: 10,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ScanScreen()),
            );
          } else {
            setState(() => _currentIndex = index);
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: "Scan"),
          BottomNavigationBarItem(icon: Icon(Icons.layers), label: "Collection"),
        ],
      ),
    );
  }

  Widget _buildHomeBody(BuildContext context, double screenWidth, double screenHeight, double topPadding, ThemeData theme, bool isLight) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.045, vertical: screenHeight * 0.02),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: topPadding),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Comic Scanner",
                      style: TextStyle(
                          color: theme.colorScheme.onSurface,
                          fontSize: screenWidth * 0.055,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    const SizedBox(width: 6),

                    IconButton(
                      key: const ValueKey('global_theme_toggle_btn'),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        themeNotifier.value = themeNotifier.value == ThemeMode.light
                            ? ThemeMode.dark
                            : ThemeMode.light;
                      },
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: Icon(
                          themeNotifier.value == ThemeMode.light
                              ? Icons.wb_sunny_rounded
                              : Icons.nightlight_round,
                          key: ValueKey<ThemeMode>(themeNotifier.value),
                          color: themeNotifier.value == ThemeMode.light
                              ? Colors.orangeAccent
                              : Colors.purpleAccent,
                          size: screenWidth * 0.06,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PaywallScreen())),
                icon: Container(
                  padding: EdgeInsets.all(screenWidth * 0.02),
                  decoration: BoxDecoration(
                    color: isLight ? Colors.grey.shade100 : const Color(0xFF1A1A1A),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.amber.withOpacity(0.5)),
                  ),
                  child: Icon(Icons.workspace_premium, color: Colors.amber, size: screenWidth * 0.055),
                ),
              ),
            ],
          ),


          SizedBox(height: screenHeight * 0.02),

          Container(
            padding: EdgeInsets.all(screenWidth * 0.05),
            decoration: BoxDecoration(
              color: isLight ? Colors.white : const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(screenWidth * 0.06),
              border: isLight ? Border.all(color: Colors.grey.shade200, width: 1) : null,
              boxShadow: isLight ? [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))] : null,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.style, color: Colors.orange, size: screenWidth * 0.07),
                    SizedBox(width: screenWidth * 0.02),
                    Icon(Icons.ac_unit, color: Colors.blue, size: screenWidth * 0.07),
                    SizedBox(width: screenWidth * 0.02),
                    Icon(Icons.security, color: Colors.green, size: screenWidth * 0.07),
                  ],
                ),
                SizedBox(height: screenHeight * 0.02),
                Text(
                    "What's this comic worth?",
                    style: TextStyle(color: theme.colorScheme.onSurface, fontSize: screenWidth * 0.05, fontWeight: FontWeight.bold)
                ),
                SizedBox(height: screenHeight * 0.005),
                Text(
                    "Take a photo to find out your comic's value",
                    style: TextStyle(color: isLight ? Colors.black54 : Colors.grey[400], fontSize: screenWidth * 0.032)
                ),
                SizedBox(height: screenHeight * 0.025),
                SizedBox(
                  width: double.infinity,
                  height: screenHeight * 0.06,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(screenWidth * 0.04)),
                      elevation: isLight ? 2 : 0,
                    ),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ScanScreen())),
                    icon: Icon(Icons.qr_code_scanner, color: Colors.white, size: screenWidth * 0.05),
                    label: Text("SCAN NOW", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: screenWidth * 0.038)),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: screenHeight * 0.025),

          BlocBuilder<ScanBloc, ScanState>(
            builder: (context, scanState) {
              int totalCards = scanState.scannedComics.length;
              double totalValue = 0;

              for (var comic in scanState.scannedComics) {
                String priceStr = comic['price'].toString().replaceAll(RegExp(('[^\d.]')), '');
                if (priceStr.contains('.')) {
                  totalValue += double.tryParse(priceStr) ?? 0;
                } else {
                  totalValue += double.tryParse(priceStr.substring(0, priceStr.length > 3 ? 3 : priceStr.length)) ?? 0;
                }
              }

              return Row(
                children: [
                  _buildStatCard("1", "Collections", Icons.folder_open, screenWidth, theme, isLight),
                  SizedBox(width: screenWidth * 0.025),
                  _buildStatCard("$totalCards", "Total Cards", Icons.layers, screenWidth, theme, isLight),
                  SizedBox(width: screenWidth * 0.025),
                  _buildStatCard("\$${totalValue.toStringAsFixed(0)}", "Total Value", Icons.monetization_on_outlined, screenWidth, theme, isLight),
                ],
              );
            },
          ),

          SizedBox(height: screenHeight * 0.035),
          Text(
              "Comic Book Basics",
              style: TextStyle(color: theme.colorScheme.onSurface, fontSize: screenWidth * 0.045, fontWeight: FontWeight.bold)
          ),
          SizedBox(height: screenHeight * 0.015),

          _buildGuideTile(
            context,
            screenWidth: screenWidth,
            title: "Comic Book Collecting & Value Basics",
            subtitle: "Understand how comics work and why some issues are valuable.",
            icon: Icons.menu_book,
            imagePath: "assets/images/home1.png",
            content: ["Value is driven by several key factors like first appearances and scarcity."],
            theme: theme,
            isLight: isLight,
          ),

          _buildGuideTile(
            context,
            screenWidth: screenWidth,
            title: "Understanding Comic Grading",
            subtitle: "Learn how the condition of a book affects its market price.",
            icon: Icons.gavel_outlined,
            imagePath: "assets/images/home2.png",
            content: [
              "Comic book grading scales run from 0.1 (Poor) up to a perfect 10.0 (Gem Mint).\n\n"
                  "Even minor flaws like spine ticks, corner creases, or yellowing pages can significantly drop a comic's value.\n\n"
                  "Professional grading services like CGC or CBCS encapsulate books in protective plastic slabs to lock in their official condition state."
            ],
            theme: theme,
            isLight: isLight,
          ),

          _buildGuideTile(
            context,
            screenWidth: screenWidth,
            title: "Spotting Key Issues & Variants",
            subtitle: "How to identify first appearances, origin stories, and rare covers.",
            icon: Icons.auto_awesome_outlined,
            imagePath: "assets/images/home3.png",
            content: [
              "A 'Key Issue' is a comic that contains an important event, such as the first appearance of a major superhero or villain.\n\n"
                  "Variant covers are alternative artworks released in limited ratios (e.g., 1:25 or 1:100), making them highly sought after by completionist collectors.\n\n"
                  "Always look for classic historical eras like the Golden, Silver, or Bronze Age, as earlier volumes carry immense scarcity premiums."
            ],
            theme: theme,
            isLight: isLight,
          ),


        ],
      ),
    );
  }

  Widget _buildCollectionBody(BuildContext context, double screenWidth, double topPadding, ThemeData theme, bool isLight) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.045),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: topPadding + 10),
          Text(
            "Scanned Archive",
            style: TextStyle(color: theme.colorScheme.onSurface, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: BlocBuilder<ScanBloc, ScanState>(
              builder: (context, state) {
                if (state.scannedComics.isEmpty) {
                  return Center(
                    child: Text(
                        "No comics scanned yet.",
                        style: TextStyle(color: isLight ? Colors.black45 : Colors.grey, fontSize: 16)
                    ),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: state.scannedComics.length,
                  itemBuilder: (context, index) {
                    final comic = state.scannedComics[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ScanResultScreen(
                              comicData: comic,
                              imageBytes: comic['imageBytes'],
                              isFromCollection: true,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isLight ? Colors.white : const Color(0xFF141414),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: isLight ? Colors.grey.shade200 : Colors.white10),
                          boxShadow: isLight ? [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6, offset: const Offset(0, 2))] : null,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: screenWidth * 0.15,
                              height: screenWidth * 0.2,
                              decoration: BoxDecoration(
                                color: isLight ? Colors.grey.shade100 : const Color(0xFF1A1A1A),
                                borderRadius: BorderRadius.circular(8),
                                image: comic['imageBytes'] != null && comic['imageBytes'] is Uint8List
                                    ? DecorationImage(
                                  image: MemoryImage(comic['imageBytes']),
                                  fit: BoxFit.cover,
                                )
                                    : null,
                              ),
                              child: comic['imageBytes'] != null && comic['imageBytes'] is Uint8List
                                  ? null
                                  : const Icon(Icons.image, color: Colors.grey),
                            ),
                            SizedBox(width: screenWidth * 0.04),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    comic['title'],
                                    style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 15),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "${comic['publisher']} • ${comic['year']}",
                                    style: TextStyle(color: isLight ? Colors.black54 : Colors.grey, fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              comic['price'],
                              style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String count, String title, IconData icon, double screenWidth, ThemeData theme, bool isLight) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: screenWidth * 0.04, horizontal: screenWidth * 0.02),
        decoration: BoxDecoration(
          color: isLight ? Colors.white : const Color(0xFF141414),
          borderRadius: BorderRadius.circular(screenWidth * 0.04),
          border: isLight ? Border.all(color: Colors.grey.shade200) : null,
        ),
        child: Column(
          children: [
            Icon(icon, color: theme.colorScheme.primary, size: screenWidth * 0.05),
            SizedBox(height: screenWidth * 0.02),
            Text(
                count,
                style: TextStyle(color: theme.colorScheme.onSurface, fontSize: screenWidth * 0.042, fontWeight: FontWeight.bold)
            ),
            SizedBox(height: screenWidth * 0.005),
            Text(
                title,
                style: TextStyle(color: isLight ? Colors.black54 : Colors.grey, fontSize: screenWidth * 0.028),
                maxLines: 1,
                overflow: TextOverflow.ellipsis
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuideTile(
      BuildContext context, {
        required double screenWidth,
        required String title,
        required String subtitle,
        required IconData icon,
        required String imagePath,
        required List<String> content,
        required ThemeData theme,
        required bool isLight,
      }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: screenWidth * 0.015),
      decoration: BoxDecoration(
        color: isLight ? Colors.white : const Color(0xFF141414),
        borderRadius: BorderRadius.circular(screenWidth * 0.04),
        border: isLight ? Border.all(color: Colors.grey.shade200) : null,
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenWidth * 0.02),
        leading: Container(
          width: screenWidth * 0.12,
          height: screenWidth * 0.12,
          decoration: BoxDecoration(
              color: isLight ? Colors.grey.shade100 : const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(screenWidth * 0.03)
          ),
          child: Icon(icon, color: isLight ? Colors.black54 : Colors.grey[400], size: screenWidth * 0.055),
        ),
        title: Text(
            title,
            style: TextStyle(color: theme.colorScheme.onSurface, fontSize: screenWidth * 0.036, fontWeight: FontWeight.bold)
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
              subtitle,
              style: TextStyle(color: isLight ? Colors.black54 : Colors.grey, fontSize: screenWidth * 0.03),
              maxLines: 2,
              overflow: TextOverflow.ellipsis
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: isLight ? Colors.black38 : Colors.grey, size: screenWidth * 0.035),
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ArticleDetailScreen(
                    title: title,
                    imagePath: imagePath,
                    contentSections: content
                )
            )
        ),
      ),
    );
  }}