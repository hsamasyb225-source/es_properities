import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSearchAndFilters extends StatelessWidget {
  final TextEditingController searchController;
  final String selectedListingType; // 'all' | 'sale' | 'rent'
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onListingTypeChanged;
  final VoidCallback? onFilterButtonTap;

  const HomeSearchAndFilters({
    super.key,
    required this.searchController,
    required this.selectedListingType,
    required this.onSearchChanged,
    required this.onListingTypeChanged,
    this.onFilterButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF0F766E);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 44.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: TextField(
                    controller: searchController,
                    onChanged: onSearchChanged,
                    style: TextStyle(fontSize: 13.sp),
                    decoration: InputDecoration(
                      hintText: 'ابحث بالمدينة، الحي، أو اسم العقار..',
                      hintStyle: TextStyle(
                        fontSize: 12.sp,
                        color: const Color(0xFF9CA3AF),
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        size: 20.sp,
                        color: const Color(0xFF9CA3AF),
                      ),
                      suffixIcon: searchController.text.isNotEmpty
                          ? IconButton(
                        icon: Icon(Icons.close_rounded, size: 18.sp),
                        onPressed: () {
                          searchController.clear();
                          onSearchChanged('');
                        },
                      )
                          : null,
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 11.h),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              InkWell(
                onTap: onFilterButtonTap,
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  width: 44.h,
                  height: 44.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Icon(
                    Icons.tune_rounded,
                    size: 20.sp,
                    color: primaryTeal,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 34.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              _FilterChipItem(
                label: 'الكل',
                isSelected: selectedListingType == 'all',
                onTap: () => onListingTypeChanged('all'),
              ),
              SizedBox(width: 8.w),
              _FilterChipItem(
                label: 'للبيع',
                isSelected: selectedListingType == 'sale',
                onTap: () => onListingTypeChanged('sale'),
              ),
              SizedBox(width: 8.w),
              _FilterChipItem(
                label: 'للإيجار',
                isSelected: selectedListingType == 'rent',
                onTap: () => onListingTypeChanged('rent'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChipItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF0F766E);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? primaryTeal : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? primaryTeal : const Color(0xFFE5E7EB),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5.sp,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : const Color(0xFF374151),
          ),
        ),
      ),
    );
  }
}