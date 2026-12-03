import '../entities/property_entity.dart';

abstract class PropertiesRepository {
  Future<List<PropertyEntity>> getProperties({
    String? countryCode,
    String? listingType,
  });

  Future<void> addProperty(PropertyEntity property);

}