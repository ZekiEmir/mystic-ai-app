import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const String _supabaseUrl = 'https://ltlsduzrwuxevxhlckuu.supabase.co';
  static const String _supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imx0bHNkdXpyd3V4ZXZ4aGxja3V1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY3NTAzMjEsImV4cCI6MjA4MjMyNjMyMX0.ggL63dFvsXO6QCIZkkTqbYUmI45kZ8A1m1cQShrK4jg';

  static final SupabaseService _instance = SupabaseService._internal();

  factory SupabaseService() {
    return _instance;
  }

  SupabaseService._internal();

  Future<void> initialize() async {
    await Supabase.initialize(
      url: _supabaseUrl,
      anonKey: _supabaseAnonKey,
    );
  }

  SupabaseClient get client => Supabase.instance.client;

  // Auth Methods
  Future<void> signInAnonymously() async {
    await client.auth.signInAnonymously();
  }

  // Database Methods
  Future<void> saveReading({
    required String userId,
    required String type, // 'coffee' or 'dream'
    required String content,
    required String aiResponse,
  }) async {
    await client.from('readings').insert({
      'user_id': userId,
      'type': type,
      'content': content,
      'ai_response': aiResponse,
      'created_at': DateTime.now().toIso8601String(),
    });
  }
}
