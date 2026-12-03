import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/country_entity.dart';

part 'countries_state.freezed.dart';

@freezed
class CountriesState with _$CountriesState {
  const factory CountriesState.initial() = _Initial;
  const factory CountriesState.loading() = _Loading;
  const factory CountriesState.loaded(List<CountryEntity> countries) = _Loaded;
  const factory CountriesState.error(String message) = _Error;
}