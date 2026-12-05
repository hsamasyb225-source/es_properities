import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../countries/domain/entities/country_entity.dart';

class HomeHeader extends StatelessWidget {
  final List<CountryEntity> countries;
  final String? selectedCountryCode;
  final ValueChanged<String?> onCountryChanged;
  final VoidCallback? onNotificationsTap;

  const HomeHeader({
    super.key,
    required this.countries,
    required this.selectedCountryCode,
    required this.onCountryChanged,
    this.onNotificationsTap,
  });

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF0F766E);

    String currentLabel = 'كل الدول';
    if (selectedCountryCode != null && selectedCountryCode!.trim().isNotEmpty) {
      final normalized = selectedCountryCode!.trim().toUpperCase();
      for (final country in countries) {
        if (country.code.toUpperCase() == normalized) {
          currentLabel = country.displayLabel;
          break;
        }
      }
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: primaryTeal,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              Icons.apartment_rounded,
              color: Colors.white,
              size: 22.sp,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ES Properties',
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF111827),
                    height: 1.15,
                  ),
                ),
                Text(
                  'استكشف العقارات',
                  style: TextStyle(
                    fontSize: 11.5.sp,
                    color: const Color(0xFF6B7280),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // قائمة الدول القادمة من CountriesCubit
          PopupMenuButton<String?>(
            initialValue: selectedCountryCode,
            onSelected: onCountryChanged,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            itemBuilder: (_) => <PopupMenuEntry<String?>>[
              PopupMenuItem<String?>(
                value: null,
                child: Text(
                  'كل الدول',
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
              ...countries.map(
                    (country) => PopupMenuItem<String?>(
                  value: country.code,
                  child: Text(
                    '${country.displayLabel} (${country.code})',
                    style: TextStyle(fontSize: 13.sp),
                  ),
                ),
              ),
            ],
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.public_rounded,
                    size: 15.sp,
                    color: primaryTeal,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    currentLabel,
                    style: TextStyle(
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1F2937),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 16.sp,
                    color: const Color(0xFF4B5563),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(width: 8.w),

          // زر الإشعارات
          InkWell(
            onTap: onNotificationsTap,
            borderRadius: BorderRadius.circular(20.r),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 36.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Icon(
                    Icons.notifications_none_rounded,
                    size: 20.sp,
                    color: const Color(0xFF1F2937),
                  ),
                ),
                Positioned(
                  top: 2.h,
                  right: 2.w,
                  child: Container(
                    width: 8.w,
                    height: 8.w,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD97706),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}