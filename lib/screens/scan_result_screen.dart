import 'dart:typed_data';
import 'package:flutter/material.dart';

import '../database/app_database.dart';
import '../main.dart';

class ScanResultScreen extends StatelessWidget {
  final Map<String, dynamic> comicData;
  final Uint8List imageBytes;
  final bool isFromCollection;

  const ScanResultScreen({
    super.key,
    required this.comicData,
    required this.imageBytes,
    this.isFromCollection = false,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    final String title = comicData['title'] ?? 'Unknown Comic';
    final String price = comicData['price'] ?? '\$0';
    final String publisher = comicData['publisher'] ?? 'Unknown';
    final String year = comicData['year'] ?? 'N/A';
    final String issueNo = comicData['issue_number'] ?? '1';
    final String era = comicData['era'] ?? 'N/A';
    final int rarityScore = comicData['rarity_score'] ?? 5;
    final String rarityLabel = comicData['rarity_label'] ?? 'Common';
    final List<dynamic> characters = comicData['characters'] ?? [];
    final List<dynamic> keyFacts = comicData['key_facts'] ?? [];
    final String ebayLow = comicData['ebay_low'] ?? '\$0';
    final String ebayAvg = comicData['ebay_avg'] ?? '\$0';
    final String ebayHigh = comicData['ebay_high'] ?? '\$0';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(6.0),
          child: CircleAvatar(
            backgroundColor: isLight ? Colors.black.withOpacity(0.05) : Colors.white.withOpacity(0.05),
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        actions: [
          CircleAvatar(
            backgroundColor: isLight ? Colors.black.withOpacity(0.05) : Colors.white.withOpacity(0.05),
            child: IconButton(
              icon: Icon(Icons.ios_share, color: theme.colorScheme.onSurface),
              onPressed: () {},
            ),
          ),
          SizedBox(width: screenWidth * 0.04),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.045),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: screenWidth * 0.55,
                    height: screenHeight * 0.32,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: theme.colorScheme.primary.withOpacity(0.25),
                          blurRadius: 30,
                          spreadRadius: 2,
                        )
                      ],
                      image: DecorationImage(
                        image: MemoryImage(imageBytes),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              color: theme.colorScheme.onSurface,
                              fontSize: screenWidth * 0.055,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Comic Book",
                            style: TextStyle(color: isLight ? Colors.black54 : Colors.grey[600], fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        publisher.toUpperCase(),
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.025),

                _buildSectionHeader(Icons.edit_outlined, "REFERENCE PRICE", theme),
                _buildCardWrapper(
                  isLight: isLight,
                  child: Column(
                    crossAxisAlignment:  CrossAxisAlignment.start,
                    children: [
                      Text("ESTIMATED VALUE", style: TextStyle(color: isLight ? Colors.black54 : Colors.grey[600], fontSize: 11, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(
                        price,
                        style: TextStyle(color: theme.colorScheme.primary, fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.025),

                _buildSectionHeader(Icons.star, "RARITY SCORE", theme),
                _buildCardWrapper(
                  isLight: isLight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text("$rarityScore", style: const TextStyle(color: Colors.orange, fontSize: 20, fontWeight: FontWeight.bold)),
                          Text("/10", style: TextStyle(color: isLight ? Colors.black54 : Colors.grey[600], fontSize: 14)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: rarityScore / 10.0,
                          backgroundColor: isLight ? Colors.grey.shade200 : const Color(0xFF242427),
                          color: Colors.orange,
                          minHeight: 8,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(rarityLabel, style: const TextStyle(color: Colors.orange, fontSize: 11, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.025),

                _buildSectionHeader(Icons.account_balance_wallet_outlined, "COMIC DETAILS", theme),
                _buildCardWrapper(
                  isLight: isLight,
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _buildDetailRow("Publisher", publisher, true, theme, isLight),
                      _buildDetailRow("Series", title, true, theme, isLight),
                      _buildDetailRow("Issue No.", issueNo, true, theme, isLight),
                      _buildDetailRow("Year", year, true, theme, isLight),
                      _buildDetailRow("Era", era, true, theme, isLight),
                      _buildDetailRow("Condition", "Very Fine to Near Mint (VF/NM)", false, theme, isLight),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.025),

                _buildSectionHeader(Icons.people_outline, "CHARACTERS", theme),
                _buildCardWrapper(
                  isLight: isLight,
                  child: characters.isEmpty
                      ? Text("No character tags available.", style: TextStyle(color: isLight ? Colors.black45 : Colors.grey, fontSize: 13))
                      : Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: characters.map((char) {
                      String firstLetter = char.toString().isNotEmpty ? char.toString()[0].toUpperCase() : 'C';
                      return _buildCharacterChip(firstLetter, char.toString(), theme, isLight);
                    }).toList(),
                  ),
                ),
                SizedBox(height: screenHeight * 0.025),

                _buildSectionHeader(Icons.info_outline, "KEY FACTS", theme),
                _buildCardWrapper(
                  isLight: isLight,
                  child: keyFacts.isEmpty
                      ? Text("No data facts processed.", style: TextStyle(color: isLight ? Colors.black45 : Colors.grey, fontSize: 13))
                      : Column(
                    children: keyFacts.map((fact) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _buildFactBullet(fact.toString(), theme),
                      );
                    }).toList(),
                  ),
                ),
                SizedBox(height: screenHeight * 0.025),

                _buildSectionHeader(Icons.storefront_outlined, "EBAY MARKET PRICES", theme),
                Row(
                  children: [
                    _buildEbayCard("LOW", ebayLow, Colors.green, theme, isLight),
                    SizedBox(width: screenWidth * 0.025),
                    _buildEbayCard("AVERAGE", ebayAvg, theme.colorScheme.primary, theme, isLight, isActive: true),
                    SizedBox(width: screenWidth * 0.025),
                    _buildEbayCard("HIGHEST", ebayHigh, Colors.orange, theme, isLight),
                  ],
                ),

                SizedBox(height: screenHeight * 0.14),
              ],
            ),
          ),

          Positioned(
            bottom: mediaQuery.padding.bottom + 16,
            left: screenWidth * 0.045,
            right: screenWidth * 0.045,
            child: SizedBox(
              width: double.infinity,
              height: screenHeight * 0.062,
              child: isFromCollection
                  ? Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E3A2F),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF2E7D32), width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle_rounded, color: Color(0xFF4CAF50), size: 22),
                    SizedBox(width: screenWidth * 0.02),
                    const Text(
                      "Saved to Offline Collection",
                      style: TextStyle(
                        color: Color(0xFF4CAF50),
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              )
                  : ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: isLight ? 3 : 5,
                ),
                onPressed: () async {
                  final companion = ComicCollectionCompanion.insert(
                    title: title,
                    price: price,
                    publisher: publisher,
                    year: year,
                    issueNumber: issueNo,
                    era: era,
                    rarityScore: rarityScore,
                    rarityLabel: rarityLabel,
                    characters: characters.join(','),
                    keyFacts: keyFacts.join('|'),
                    ebayLow: ebayLow,
                    ebayAvg: ebayAvg,
                    ebayHigh: ebayHigh,
                    imageBytes: imageBytes,
                  );

                  await database.saveComic(companion);

                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("$title successfully saved offline!"),
                        backgroundColor: Colors.green[700],
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text(
                  "Save to Collection",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 2),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 18),
          const SizedBox(width: 8),
          Text(
              title,
              style: TextStyle(
                  color: theme.colorScheme.onSurface.withOpacity(0.8),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5
              )
          ),
        ],
      ),
    );
  }

  Widget _buildCardWrapper({required Widget child, required bool isLight, EdgeInsets? padding}) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isLight ? Colors.white : const Color(0xFF141416),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isLight ? Colors.grey.shade200 : Colors.white.withOpacity(0.04)),
        boxShadow: isLight ? [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 2))] : null,
      ),
      child: child,
    );
  }

  Widget _buildDetailRow(String label, String value, bool showBorder, ThemeData theme, bool isLight) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          border: showBorder
              ? Border(bottom: BorderSide(color: isLight ? Colors.grey.shade100 : const Color(0xFF1F1F23), width: 1))
              : null
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: isLight ? Colors.black54 : Colors.grey, fontSize: 13)),
          Expanded(
            child: Text(
                value,
                style: TextStyle(color: theme.colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.w500),
                textAlign: TextAlign.end,
                maxLines: 1,
                overflow: TextOverflow.ellipsis
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacterChip(String initial, String name, ThemeData theme, bool isLight) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
          color: isLight ? Colors.grey.shade100 : const Color(0xFF1C1C1E),
          borderRadius: BorderRadius.circular(20)
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 9,
            backgroundColor: theme.colorScheme.primary,
            child: Text(initial, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
          Text(name, style: TextStyle(color: theme.colorScheme.onSurface, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildFactBullet(String text, ThemeData theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
            padding: const EdgeInsets.only(top: 5),
            child: CircleAvatar(radius: 3, backgroundColor: theme.colorScheme.primary)
        ),
        const SizedBox(width: 10),
        Expanded(
            child: Text(
                text,
                style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.9), fontSize: 13, height: 1.4)
            )
        ),
      ],
    );
  }

  Widget _buildEbayCard(String status, String val, Color highlightColor, ThemeData theme, bool isLight, {bool isActive = false}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isActive ? highlightColor : (isLight ? Colors.white : const Color(0xFF141416)),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: isActive
                  ? Colors.transparent
                  : (isLight ? Colors.grey.shade200 : Colors.white.withOpacity(0.04))
          ),
          boxShadow: isLight && !isActive ? [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6, offset: const Offset(0, 2))] : null,
        ),
        child: Column(
          children: [
            Text(
                status,
                style: TextStyle(color: isActive ? Colors.white70 : (isLight ? Colors.black45 : Colors.grey), fontSize: 10, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 6),
            Text(
                val,
                style: TextStyle(color: isActive ? Colors.white : highlightColor, fontSize: 18, fontWeight: FontWeight.bold)
            ),
          ],
        ),
      ),
    );
  }
}