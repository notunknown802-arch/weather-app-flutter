import 'package:flutter/material.dart';

import '../services/weather_service.dart';
import '../services/gemini_service.dart';

import '../widgets/weather_card.dart';
import '../widgets/suggestion_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController cityController =
  TextEditingController();

  final WeatherService weatherService = WeatherService();
  final GeminiService geminiService = GeminiService();

  Map<String, dynamic>? weatherData;

  String aiSuggestion = '';

  bool isLoading = false;

  Future<void> fetchWeather() async {
    if (cityController.text.isEmpty) return;

    setState(() {
      isLoading = true;
    });

    try {
      final weather =
      await weatherService.getWeather(cityController.text);

      final suggestion =
      await geminiService.getSuggestion(weather);

      setState(() {
        weatherData = weather;
        aiSuggestion = suggestion;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather AI App'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: 'Enter city name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: fetchWeather,
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (isLoading)
              const CircularProgressIndicator(),

            if (weatherData != null)
              WeatherCard(weather: weatherData!),

            const SizedBox(height: 20),

            if (aiSuggestion.isNotEmpty)
              SuggestionCard(
                suggestion: aiSuggestion,
              ),
          ],
        ),
      ),
    );
  }
}