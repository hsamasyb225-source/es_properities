import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/property_entity.dart';
import '../../domain/repositories/properties_repository.dart';
import '../models/property_model.dart';

class PropertiesRepositoryImpl implements PropertiesRepository {
  final SupabaseClient _supabase;

  PropertiesRepositoryImpl(this._supabase);

  @override
  Future<List<PropertyEntity>> getProperties({
    String? countryCode,
    String? listingType,
    String? searchQuery,
  }) async {
    try {
      var query = _supabase
          .from('properties')
          .select()
          .eq('status', 'active');

      final normalizedCountry = countryCode?.trim().toUpperCase();
      if (normalizedCountry != null &&
          normalizedCountry.isNotEmpty &&
          normalizedCountry != 'ALL') {
        query = query.eq('country_code', normalizedCountry);
      }

      final normalizedType = listingType?.trim().toLowerCase();
      if (normalizedType != null &&
          normalizedType.isNotEmpty &&
          normalizedType != 'all') {
        query = query.eq('listing_type', normalizedType);
      }

      final trimmedQuery = searchQuery?.trim() ?? '';
      if (trimmedQuery.isNotEmpty) {
        query = query.or(
          'title.ilike.%$trimmedQuery%,city.ilike.%$trimmedQuery%,district.ilike.%$trimmedQuery%',
        );
      }

      final rows = await query.order('created_at', ascending: false);

      return (rows as List)
          .map(
            (item) => PropertyModel.fromJson(
          Map<String, dynamic>.from(item as Map),
        ).toEntity(),
      )
          .toList();
    } catch (e) {
      throw ServerFailure('تعذر جلب العقارات: $e');
    }
  }

  @override
  Future<void> addProperty(PropertyEntity property) async {
    try {
      final model = PropertyModel.fromEntity(property);
      await _supabase.from('properties').insert(model.toInsertJson());
    } catch (e) {
      throw ServerFailure('تعذر إضافة العقار: $e');
    }

  }
}