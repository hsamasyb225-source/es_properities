import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  SupabaseService._();

  static Future<void> init() async {
    final supabaseUrl = (dotenv.env['SUPABASE_URL'] ?? '').trim().isNotEmpty
        ? dotenv.env['SUPABASE_URL']!.trim()
        : const String.fromEnvironment('SUPABASE_URL', defaultValue: '').trim();

    final supabaseAnonKey =
    (dotenv.env['SUPABASE_ANON_KEY'] ?? '').trim().isNotEmpty
        ? dotenv.env['SUPABASE_ANON_KEY']!.trim()
        : const String.fromEnvironment(
      'SUPABASE_ANON_KEY',
      defaultValue: '',
    ).trim();

    if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
      throw StateError(
        'الرجاء إضافة SUPABASE_URL و SUPABASE_ANON_KEY داخل ملف .env',
      );
    }

    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}