import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/app_theme.dart';
import 'core/di/injection.dart';
import 'core/supabase_service.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/countries/presentation/cubit/countries_cubit.dart';
import 'features/properties/data/repositories/properties_repository_impl.dart';
import 'features/properties/presentation/cubit/properties_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await SupabaseService.init();
  configureDependencies();

  final propertiesRepository = PropertiesRepositoryImpl(SupabaseService.client);

  runApp(
    MyApp(propertiesRepository: propertiesRepository),
  );
}

class MyApp extends StatelessWidget {
  final PropertiesRepositoryImpl propertiesRepository;

  const MyApp({
    super.key,
    required this.propertiesRepository,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<AuthCubit>(create: (_) => getIt<AuthCubit>()),
            BlocProvider<CountriesCubit>(
              create: (_) => getIt<CountriesCubit>()..fetchCountries(),
            ),
            BlocProvider<PropertiesCubit>(
              create: (_) => getIt<PropertiesCubit>()..fetchProperties(),
            ),
          ],

          child: MaterialApp(
            title: 'ES Properties',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            home: const LoginScreen(),
          ),
        );
      },
    );
  }
}