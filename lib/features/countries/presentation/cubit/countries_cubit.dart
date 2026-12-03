import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/country_entity.dart';
import '../../domain/repositories/countries_repository.dart';
import 'countries_state.dart';

class CountriesCubit extends Cubit<CountriesState> {
  final CountriesRepository _repository;

  CountriesCubit(this._repository) : super(const CountriesState.initial());

  Future<void> fetchCountries({bool forceRefresh = false}) async {
    final alreadyLoaded = state.maybeWhen(
      loaded: (countries) => countries.isNotEmpty,
      orElse: () => false,
    );
    if (alreadyLoaded && !forceRefresh) return;

    emit(const CountriesState.loading());
    try {
      final countries = await _repository.getCountries();
      emit(CountriesState.loaded(countries));
    } on Failure catch (e) {
      emit(CountriesState.error(e.message));
    } catch (e) {
      emit(CountriesState.error('حدث خطأ غير متوقع أثناء جلب الدول: $e'));
    }
  }

  CountryEntity? findByCode(String? code) {
    if (code == null || code.trim().isEmpty) return null;
    final normalized = code.trim().toUpperCase();
    return state.whenOrNull(
      loaded: (countries) {
        for (final country in countries) {
          if (country.code == normalized) return country;
        }
        return null;
      },
    );
  }

  String? defaultCurrencyForCode(String? code) {
    return findByCode(code)?.defaultCurrency;
  }
}