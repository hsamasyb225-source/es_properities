import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/property_entity.dart';
import '../../domain/repositories/properties_repository.dart';
import 'properties_state.dart';

class PropertiesCubit extends Cubit<PropertiesState> {
  final PropertiesRepository _repository;

  PropertiesCubit(this._repository) : super(const PropertiesState.initial());

  Future<void> fetchProperties({
    String? countryCode,
    String? listingType,
  }) async {
    emit(const PropertiesState.loading());
    try {
      final items = await _repository.getProperties(
        countryCode: countryCode,
        listingType: listingType,
      );
      emit(PropertiesState.loaded(items));
    } on Failure catch (e) {
      emit(PropertiesState.error(e.message));
    } catch (e) {
      emit(PropertiesState.error('حدث خطأ غير متوقع: $e'));
    }
  }

  Future<void> addProperty(PropertyEntity property) async {
    emit(const PropertiesState.loading());
    try {
      await _repository.addProperty(property);
      await fetchProperties();
    } on Failure catch (e) {
      emit(PropertiesState.error(e.message));
    } catch (e) {
      emit(PropertiesState.error('حدث خطأ أثناء الإضافة: $e'));
    }
  }
}