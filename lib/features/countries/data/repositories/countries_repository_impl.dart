import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/country_entity.dart';
import '../../domain/repositories/countries_repository.dart';
import '../models/country_model.dart';

class CountriesRepositoryImpl implements CountriesRepository {
  final SupabaseClient _supabase;

  CountriesRepositoryImpl(this._supabase);

  @override
  Future<List<CountryEntity>> getCountries() async {
    try {
      final rows = await _supabase
          .from('countries')
          .select('code, name_en, name_ar, default_currency, phone_code')
          .order('name_ar', ascending: true);

      return (rows as List)
          .map(
            (item) => CountryModel.fromJson(
          Map<String, dynamic>.from(item as Map),
        ).toEntity(),
      )
          .toList();
    } catch (e) {
      throw ServerFailure('تعذر جلب قائمة الدول: $e');
    }
  }
}