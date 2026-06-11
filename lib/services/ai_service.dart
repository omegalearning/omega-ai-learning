import 'dart:convert';

import 'package:http/http.dart' as http;

class AiService {
  /// Never store real API keys in source code.
  ///
  /// Run Flutter with:
  ///
  /// flutter run --dart-define=GEMINI_API_KEY=YOUR_API_KEY
  ///
  static const String apiKey = String.fromEnvironment(
    'GEMINI_API_KEY',
    defaultValue: '',
  );

  static const String model = 'gemini-2.5-flash';

  static Future<String> askAi(String prompt) async {
    if (apiKey.isEmpty) {
      return "AI is not configured.";
    }

    try {
      final response = await http.post(
        Uri.parse(
          "https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$apiKey",
        ),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {
                  "text": prompt,
                }
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data["candidates"][0]["content"]["parts"][0]["text"] ??
            "No response received.";
      }

      return "Error ${response.statusCode}";
    } catch (e) {
      return "AI Error: $e";
    }
  }
}