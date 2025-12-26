import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  static const String _apiKey = 'AIzaSyA3g752eKdPZQ3PB4onRNGq9Cfb1-HxgB8';
  
  late final GenerativeModel _visionModel;
  late final GenerativeModel _textModel;

  static final GeminiService _instance = GeminiService._internal();

  factory GeminiService() {
    return _instance;
  }

  GeminiService._internal() {
    _visionModel = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: _apiKey,
    );
    _textModel = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: _apiKey,
    );
  }

  // Dream Interpretation (Text only)
  Future<String?> interpretDream(String dreamText) async {
    final prompt = 'Sen mistik bir kâhinsin. Şu rüyayı mistik ve gizemli bir dille, ama aynı zamanda psikolojik derinliği olacak şekilde yorumla: $dreamText';
    final content = [Content.text(prompt)];
    
    try {
      final response = await _textModel.generateContent(content);
      return response.text;
    } catch (e) {
      print('Gemini Error: $e');
      return null;
    }
  }

  // Coffee Fortune Telling (Image + Text)
  Future<String?> readCoffeeFortune(File imageFile) async {
    final prompt = 'Sen tecrübeli ve mistik bir falcısın. Bu kahve fincanı fotoğrafına bak ve gördüğün sembolleri, geleceği ve uyarıları mistik bir dille anlat.';
    final imageBytes = await imageFile.readAsBytes();
    final content = [
      Content.multi([
        TextPart(prompt),
        DataPart('image/jpeg', imageBytes), // Assuming jpeg, needs handling
      ])
    ];

    try {
      final response = await _visionModel.generateContent(content);
      return response.text;
    } catch (e) {
      print('Gemini Vision Error: $e');
      return null;
    }
  }
}
