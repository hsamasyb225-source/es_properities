import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/app_theme.dart';
import '../../../countries/presentation/cubit/countries_cubit.dart';
import '../../../countries/presentation/cubit/countries_state.dart';
import '../../domain/entities/property_entity.dart';

class PropertyDetailsScreen extends StatefulWidget {
  final PropertyEntity property;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onContactOwner;

  const PropertyDetailsScreen({
    super.key,
    required this.property,
    this.isFavorite = false,
    this.onToggleFavorite,
    this.onContactOwner,
  });

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  late bool _isFavorite;
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
    context.read<CountriesCubit>().fetchCountries();
  }

  bool get _isRent => widget.property.listingType.toLowerCase() == 'rent';

  String get _formattedPrice {
    final priceStr = _formatNumber(widget.property.price);
    final currency = widget.property.currencyCode.toUpperCase();
    if (_isRent) {
      return 'شهر / $currency $priceStr';
    }
    return '$priceStr $currency';
  }

  String get _propertyTypeLabel {
    switch (widget.property.propertyType.toLowerCase()) {
      case 'villa':
        return 'فيلا';
      case 'apartment':
        return 'شقة';
      case 'house':
        return 'منزل';
      case 'penthouse':
        return 'بنتهاوس';
      default:
        return widget.property.propertyType;
    }
  }

  String _buildLocationText(BuildContext context) {
    final countryName = context.watch<CountriesCubit>().state.maybeWhen(
      loaded: (countries) {
        final code = widget.property.countryCode.trim().toUpperCase();
        for (final c in countries) {
          if (c.code.toUpperCase() == code) return c.displayLabel;
        }
        return code;
      },
      orElse: () => widget.property.countryCode.toUpperCase(),
    );

    final parts = <String>[
      widget.property.city.trim(),
      if (widget.property.district != null &&
          widget.property.district!.trim().isNotEmpty)
        widget.property.district!.trim(),
      if (countryName.isNotEmpty) countryName,
    ];

    return parts.join(' - ');
  }

  static String _formatNumber(double value) {
    final isWhole = value % 1 == 0;
    final raw = isWhole ? value.toInt().toString() : value.toStringAsFixed(0);
    return raw.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
    );
  }

  void _handleFavoriteTap() {
    setState(() => _isFavorite = !_isFavorite);
    widget.onToggleFavorite?.call();
  }

  void _handleContactTap() {
    if (widget.onContactOwner != null) {
      widget.onContactOwner!();
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('جاري فتح خيارات التواصل مع المالك...')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final property = widget.property;
    final hasImage =
        property.imageUrl != null && property.imageUrl!.trim().isNotEmpty;
    final totalImages = hasImage ? 1 : 0;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB),
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 260.h,
              pinned: true,
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              automaticallyImplyLeading: false,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    hasImage
                        ? Image.network(
                      property.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _imagePlaceholder(),
                    )
                        : _imagePlaceholder(),

                    // شريط علوي للرجوع والمفضلة
                    Positioned(
                      top: MediaQuery.of(context).padding.top + 8.h,
                      left: 16.w,
                      right: 16.w,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _CircleActionButton(
                            icon: Icons.arrow_forward_rounded,
                            onTap: () => Navigator.of(context).maybePop(),
                          ),
                          _CircleActionButton(
                            icon: _isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            iconColor: _isFavorite
                                ? const Color(0xFFDC2626)
                                : AppColors.textPrimary,
                            onTap: _handleFavoriteTap,
                          ),
                        ],
                      ),
                    ),

                    // عداد الصور أسفل الصورة
                    Positioned(
                      bottom: 12.h,
                      left: 16.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          totalImages > 0
                              ? '${_currentImageIndex + 1} / $totalImages'
                              : '0 / 0',
                          textDirection: TextDirection.ltr,
                          style: TextStyle(
                            fontSize: 11.5.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // شارات نوع العرض ونوع العقار
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 5.h,
                          ),
                          decoration: BoxDecoration(
                            color: _isRent
                                ? const Color(0xFFD97706)
                                : AppColors.primary,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            _isRent ? 'للإيجار' : 'للبيع',
                            style: TextStyle(
                              fontSize: 11.5.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 5.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFCCFBF1),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.apartment_rounded,
                                size: 14.sp,
                                color: AppColors.primary,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                _propertyTypeLabel,
                                style: TextStyle(
                                  fontSize: 11.5.sp,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),

                    // السعر
                    Text(
                      _formattedPrice,
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(height: 6.h),

                    // عنوان العقار
                    Text(
                      property.title,
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 6.h),

                    // الموقع
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 16.sp,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            _buildLocationText(context),
                            style: TextStyle(
                              fontSize: 12.5.sp,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18.h),

                    // مواصفات العقار (الغرف، الحمامات، المساحة)
                    Row(
                      children: [
                        Expanded(
                          child: _SpecCard(
                            icon: Icons.bed_outlined,
                            value: '${property.bedrooms ?? 0}',
                            label: 'غرف النوم',
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: _SpecCard(
                            icon: Icons.bathtub_outlined,
                            value: '${property.bathrooms ?? 0}',
                            label: 'الحمامات',
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: _SpecCard(
                            icon: Icons.straighten_rounded,
                            value: _formatNumber(property.areaSqm ?? 0),
                            label: 'المساحة (م²)',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    // الوصف
                    _DetailsSectionCard(
                      title: 'الوصف',
                      child: Text(
                        property.description.trim().isNotEmpty
                            ? property.description.trim()
                            : 'لا يوجد وصف إضافي متاح لهذا العقار حالياً.',
                        style: TextStyle(
                          fontSize: 13.sp,
                          height: 1.65,
                          color: const Color(0xFF374151),
                        ),
                      ),
                    ),
                    SizedBox(height: 14.h),

                    // الموقع على الخريطة
                    _DetailsSectionCard(
                      title: 'الموقع على الخريطة',
                      child: Container(
                        height: 120.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F4F1),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Stack(
                          children: [
                            Center(
                              child: Container(
                                width: 34.w,
                                height: 34.w,
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.2),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Container(
                                  width: 14.w,
                                  height: 14.w,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 10.h,
                              right: 10.w,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Text(
                                  property.district?.trim().isNotEmpty == true
                                      ? '${property.city} - ${property.district}'
                                      : property.city,
                                  style: TextStyle(
                                    fontSize: 11.5.sp,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 14.h),

                    // معلومات المالك
                    _DetailsSectionCard(
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 22.r,
                            backgroundColor: const Color(0xFFCCFBF1),
                            child: Icon(
                              Icons.person_rounded,
                              color: AppColors.primary,
                              size: 24.sp,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'مالك العقار',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    SizedBox(width: 6.w),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 2.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFCCFBF1),
                                        borderRadius: BorderRadius.circular(12.r),
                                      ),
                                      child: Text(
                                        'موثق',
                                        style: TextStyle(
                                          fontSize: 10.5.sp,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 3.h),
                                Text(
                                  'مستشار عقاري • ${property.countryCode.toUpperCase()}',
                                  style: TextStyle(
                                    fontSize: 11.5.sp,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                InkWell(
                  onTap: _handleContactTap,
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCCFBF1),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: AppColors.primary,
                      size: 22.sp,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: ElevatedButton.icon(
                      onPressed: _handleContactTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      icon: Icon(Icons.phone_in_talk_outlined, size: 19.sp),
                      label: Text(
                        'تواصل مع المالك',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: const Color(0xFFE5E7EB),
      alignment: Alignment.center,
      child: Icon(
        Icons.home_work_outlined,
        size: 52.sp,
        color: const Color(0xFF9CA3AF),
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _CircleActionButton({
    required this.icon,
    this.iconColor = AppColors.textPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        width: 38.w,
        height: 38.w,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20.sp, color: iconColor),
      ),
    );
  }
}

class _SpecCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _SpecCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 20.sp, color: AppColors.primary),
          SizedBox(height: 6.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.5.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailsSectionCard extends StatelessWidget {
  final String? title;
  final Widget child;

  const _DetailsSectionCard({
    this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 10.h),
          ],
          child,
        ],
      ),
    );
  }
}