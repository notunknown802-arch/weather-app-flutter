import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  final model = GenerativeModel(
    model: 'gemini-1.5-flash',
    apiKey: dotenv.env['GEMINI_API_KEY']!,
  );

  Future<String> getSuggestion(Map<String, dynamic> weather) async {
    final prompt = '''
City: ${weather['name']}
Temperature: ${weather['main']['temp']}°C
Condition: ${weather['weather'][0]['description']}
Humidity: ${weather['main']['humidity']}%
Wind Speed: ${weather['wind']['speed']} m/s

Give:
1. Clothing suggestion
2. Activity suggestion
3. Health advice

Keep response short and friendly.
''';

    final response = await model.generateContent([
      Content.text(prompt),
    ]);

    return response.text ?? 'No suggestion available';
  }
}