import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../countries/domain/entities/country_entity.dart';
import '../../../countries/presentation/cubit/countries_cubit.dart';
import '../../../countries/presentation/cubit/countries_state.dart';
import '../cubit/properties_cubit.dart';
import '../cubit/properties_state.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/home_header.dart';
import '../widgets/home_search_and_filters.dart';
import '../widgets/property_card.dart';
import 'add_property_screen.dart';
import 'property_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  String? _selectedCountryCode;
  String _selectedListingType = 'all';
  int _navIndex = 0;
  final Set<String> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    context.read<CountriesCubit>().fetchCountries();
    context.read<PropertiesCubit>().fetchProperties(
      countryCode: _selectedCountryCode,
      listingType: _selectedListingType,
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _triggerFetch() {
    context.read<PropertiesCubit>().fetchProperties(
      countryCode: _selectedCountryCode,
      listingType: _selectedListingType,
    );
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      if (mounted) setState(() {});
    });
  }

  void _onListingTypeChanged(String type) {
    setState(() => _selectedListingType = type);
    _triggerFetch();
  }

  void _onCountryChanged(String? code) {
    setState(() => _selectedCountryCode = code);
    _triggerFetch();
  }

  void _toggleLocalFavorite(String propertyId) {
    setState(() {
      if (_favoriteIds.contains(propertyId)) {
        _favoriteIds.remove(propertyId);
      } else {
        _favoriteIds.add(propertyId);
      }
    });
  }

  Future<void> _openAddProperty() async {
    final added = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const AddPropertyScreen()),
    );
    if (added == true && mounted) {
      _triggerFetch();
    }
  }

  @override
  Widget build(BuildContext context) {
    final countries = context.watch<CountriesCubit>().state.maybeWhen(
      loaded: (list) => list,
      orElse: () => const <CountryEntity>[],
    );

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              HomeHeader(
                countries: countries,
                selectedCountryCode: _selectedCountryCode,
                onCountryChanged: _onCountryChanged,
                onNotificationsTap: () {},
              ),
              HomeSearchAndFilters(
                searchController: _searchController,
                selectedListingType: _selectedListingType,
                onSearchChanged: _onSearchChanged,
                onListingTypeChanged: _onListingTypeChanged,
                onFilterButtonTap: () {},
              ),
              SizedBox(height: 12.h),
              Expanded(
                child: BlocBuilder<PropertiesCubit, PropertiesState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => const SizedBox.shrink(),
                      loading: () => const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF0F766E),
                        ),
                      ),
                      error: (message) => Center(
                        child: Padding(
                          padding: EdgeInsets.all(24.w),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                message,
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 13.5.sp),
                              ),
                              SizedBox(height: 12.h),
                              ElevatedButton(
                                onPressed: _triggerFetch,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0F766E),
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text('إعادة المحاولة'),
                              ),
                            ],
                          ),
                        ),
                      ),
                      loaded: (properties) {
                        final query = _searchController.text.trim().toLowerCase();
                        final filtered = properties.where((item) {
                          if (_navIndex == 2 && !_favoriteIds.contains(item.id)) {
                            return false;
                          }
                          if (query.isEmpty) return true;
                          final titleMatch =
                          item.title.toLowerCase().contains(query);
                          final cityMatch =
                          item.city.toLowerCase().contains(query);
                          final districtMatch = (item.district ?? '')
                              .toLowerCase()
                              .contains(query);
                          return titleMatch || cityMatch || districtMatch;
                        }).toList();

                        if (filtered.isEmpty) {
                          return Center(
                            child: Text(
                              _navIndex == 2
                                  ? 'لا توجد عقارات في المفضلة حالياً.'
                                  : 'لا توجد عقارات مطابقة للبحث أو الفلترة الحالية.',
                              style: TextStyle(
                                fontSize: 13.5.sp,
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                          );
                        }

                        return RefreshIndicator(
                          color: const Color(0xFF0F766E),
                          onRefresh: () async => _triggerFetch(),
                          child: ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            itemCount: filtered.length,
                            itemBuilder: (context, index) {
                              final item = filtered[index];
                              return PropertyCard(
                                property: item,
                                isFavorite: _favoriteIds.contains(item.id),
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => PropertyDetailsScreen(
                                        property: item,
                                        isFavorite:
                                        _favoriteIds.contains(item.id),
                                        onToggleFavorite: () =>
                                            _toggleLocalFavorite(item.id),
                                      ),
                                    ),
                                  );
                                },
                                onFavoriteTap: () =>
                                    _toggleLocalFavorite(item.id),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: HomeBottomNav(
          currentIndex: _navIndex,
          onTabSelected: (index) => setState(() => _navIndex = index),
          onAddPropertyTap: _openAddProperty,
        ),
      ),
    );
  }
}