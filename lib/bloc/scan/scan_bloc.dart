import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'scan_event.dart';
import 'scan_state.dart';
import 'package:http/http.dart' as http;

class ScanBloc extends Bloc<ScanEvent, ScanState> {
  ScanBloc() : super(const ScanState()) {

    on<ResetScanStateEvent>((event, emit) {
      emit(ScanState(scannedComics: state.scannedComics));
    });

    on<StartComicScan>((event, emit) async {
      emit(state.copyWith(isLoading: true, isSuccess: false, errorMessage: null));

      try {
        final model = GenerativeModel(
          model: 'gemini-2.5-flash',
          apiKey: '',
          generationConfig: GenerationConfig(responseMimeType: 'application/json'),
          httpClient: http.Client(),
        );

        final prompt = """
Analyze this comic book front cover image with extreme precision. 
Identify its full details for a collector's app appraisal framework.

You must determine:
1. "title": The main series name.
2. "issue_number": Specific issue number (e.g., "1", "300").
3. "publisher": Brand like Marvel Comics, DC Comics, Image, IDW, etc.
4. "year": Publication year (e.g., "1982").
5. "estimated_price": Total price bracket range (e.g., "\$75-\$250").
6. "era": Comic age category based on year (e.g., Golden Age, Silver Age, Bronze Age 1970-1985, Modern Age).
7. "rarity_score": An integer between 1 and 10 based on scarcity and collector demand.
8. "rarity_label": String describing rarity score (e.g., "Common", "Rare", "Very Rare", "Ultra Rare").
9. "characters": List of up to 2 main characters visible or prominent in this issue.
10. "key_facts": List of 2 historical or important production facts about this comic issue.
11. "ebay_low": Lowest matching price on eBay (numeric format string like "\$45").
12. "ebay_avg": Average market price on eBay (numeric format string like "\$120").
13. "ebay_high": Highest mint condition price on eBay (numeric format string like "\$350").

If the image is blurry, upside down, or NOT a comic book front cover at all, set "detected" to false and fill "error_message". Otherwise, set "detected" to true.

Return JSON ONLY. Do NOT wrap the response in markdown code blocks like ```json ... ```. Strict schema to follow:
{
  "detected": bool,
  "title": "string",
  "issue_number": "string",
  "publisher": "string",
  "year": "string",
  "estimated_price": "string",
  "era": "string",
  "rarity_score": int,
  "rarity_label": "string",
  "characters": ["string", "string"],
  "key_facts": ["string", "string"],
  "ebay_low": "string",
  "ebay_avg": "string",
  "ebay_high": "string",
  "error_message": "string"
}
""";
        final imagePart = DataPart('image/jpeg', event.imageBytes);

        final response = await model.generateContent([
          Content.multi([TextPart(prompt), imagePart])
        ]);

        if (response.text != null) {
          final Map<String, dynamic> data = jsonDecode(response.text!);

          if (data['detected'] == true) {
            final newComic = {
              "title": data['title'] ?? "Unknown Comic",
              "price": data['estimated_price'] ?? "\$0",
              "publisher": data['publisher'] ?? "Unknown",
              "year": data['year'] ?? "N/A",
              "issue_number": data['issue_number'] ?? "1",
              "era": data['era'] ?? "Unknown Age",
              "rarity_score": data['rarity_score'] ?? 5,
              "rarity_label": data['rarity_label'] ?? "Common",
              "characters": data['characters'] ?? ["Unknown"],
              "key_facts": data['key_facts'] ?? ["No facts available."],
              "ebay_low": data['ebay_low'] ?? "\$0",
              "ebay_avg": data['ebay_avg'] ?? "\$0",
              "ebay_high": data['ebay_high'] ?? "\$0",
              "imageBytes": event.imageBytes,
            };

            final updatedList = List<Map<String, dynamic>>.from(state.scannedComics)..add(newComic);
            emit(state.copyWith(isLoading: false, isSuccess: true, scannedComics: updatedList));
          }


          else {
            emit(state.copyWith(
              isLoading: false,
              errorMessage: data['error_message'] ?? "Try again! Please take a clearer photo.",
            ));
          }
        } else {
          emit(state.copyWith(isLoading: false, errorMessage: "System error. Please try again!"));
        }
      } catch (e) {
        debugPrint("===============================================================");
        debugPrint("[GEMINI_CRASH_REPORT] -> ACTUAL EXCEPTION: $e");
        debugPrint("===============================================================");

        emit(state.copyWith(
            isLoading: false,
            errorMessage: "Connection failed. Please try again! ($e)"
        ));
      }
    });
  }
}