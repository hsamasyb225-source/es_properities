import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/countries/data/repositories/countries_repository_impl.dart';
import '../../features/countries/domain/repositories/countries_repository.dart';
import '../../features/countries/presentation/cubit/countries_cubit.dart';
import '../../features/properties/data/repositories/properties_repository_impl.dart';
import '../../features/properties/domain/repositories/properties_repository.dart';
import '../../features/properties/presentation/cubit/properties_cubit.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  if (!getIt.isRegistered<SupabaseClient>()) {
    getIt.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  }

  // Auth
  if (!getIt.isRegistered<AuthRepository>()) {
    getIt.registerLazySingleton<AuthRepository>(
          () => AuthRepositoryImpl(getIt<SupabaseClient>()),
    );
  }
  if (!getIt.isRegistered<AuthCubit>()) {
    getIt.registerFactory<AuthCubit>(
          () => AuthCubit(getIt<AuthRepository>()),
    );
  }

  // Countries
  if (!getIt.isRegistered<CountriesRepository>()) {
    getIt.registerLazySingleton<CountriesRepository>(
          () => CountriesRepositoryImpl(getIt<SupabaseClient>()),
    );
  }
  if (!getIt.isRegistered<CountriesCubit>()) {
    getIt.registerFactory<CountriesCubit>(
          () => CountriesCubit(getIt<CountriesRepository>()),
    );
  }

  // Properties
  if (!getIt.isRegistered<PropertiesRepository>()) {
    getIt.registerLazySingleton<PropertiesRepository>(
          () => PropertiesRepositoryImpl(getIt<SupabaseClient>()),
    );
  }
  if (!getIt.isRegistered<PropertiesCubit>()) {
    getIt.registerFactory<PropertiesCubit>(
          () => PropertiesCubit(getIt<PropertiesRepository>()),
    );
  }
}