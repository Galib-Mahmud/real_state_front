import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:realstate/core/consts/image_consts.dart';
import 'package:realstate/routes/routes_name.dart';

import '../../../core/styles/text_styles.dart';

class FavouriteHomeScreen extends StatelessWidget {
  const FavouriteHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 250.w,
                    child: TextField(
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.grey,
                        ),
                        hintText: "Search Buildings",
                        hintStyle: AppTextStyles.hintStyle(),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50.r),
                          borderSide: BorderSide.none,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50.r),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50.r),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50.r),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Icon(Icons.more_horiz, color: Colors.grey),
                  ),
                ],
              ),
              SizedBox(height: 10.h),

              PropertyCard(
                imageUrl: ImageConst.onboardingBg,
                price: '€692,000',
                type: 'Apartment',
                bedrooms: 2,
                bathrooms: 3,
                garages: 3,
                area: '822 sqft',
                tags: ['Lowest price', 'Exclusive', 'Brand new'],
                address: '3284 Skyview Lane. WA 98001',
                interestedCount: 1312,
                description:
                    "The architectural firm has done an exceptional job, preserving the building's historical essence, its traditional charm...",
                isFavourite: true,
                onTap: () {
                  Get.toNamed(RoutesName.propertyDetails);
                  },
              ),
              SizedBox(height: 10.h),

              PropertyCard(
                imageUrl: ImageConst.onboardingBg,
                price: '€692,000',
                type: 'Apartment',
                bedrooms: 2,
                bathrooms: 3,
                garages: 3,
                area: '822 sqft',
                tags: ['Lowest price', 'Exclusive', 'Brand new'],
                address: '3284 Skyview Lane. WA 98001',
                interestedCount: 1312,
                description:
                    "The architectural firm has done an exceptional job, preserving the building's historical essence, its traditional charm...",
                isFavourite: false,
                onTap: () {
                  // navigate to details page
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PropertyCard extends StatelessWidget {
  final String imageUrl;
  final String price;
  final String type;
  final int bedrooms;
  final int bathrooms;
  final int garages;
  final String area;
  final List<String> tags;
  final String address;
  final int interestedCount;
  final String description;
  final VoidCallback? onTap;
  final bool isFavourite;

  const PropertyCard({
    super.key,
    required this.imageUrl,
    required this.price,
    required this.type,
    required this.bedrooms,
    required this.bathrooms,
    required this.garages,
    required this.area,
    required this.tags,
    required this.address,
    required this.interestedCount,
    required this.description,
    this.onTap,
    this.isFavourite = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 500,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Image with heart icon ---
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.r),
                  ),
                  child: Image.asset(
                    imageUrl,
                    height: 220,
                    width: 500,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      isFavourite ? Iconsax.heart5 : Iconsax.heart,
                      color: isFavourite ? Colors.redAccent : Colors.black,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),

            // --- Price ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Text(price, style: AppTextStyles.wbs22()),
            ),

            // --- Type and specs ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(type, style: AppTextStyles.subtitleStyle()),
                  SizedBox(width: 8),
                  const Icon(Icons.circle, size: 5, color: Colors.grey),
                  SizedBox(width: 8),
                  const Icon(Icons.bed_outlined, size: 18),
                  SizedBox(width: 4),
                  Text('$bedrooms', style: AppTextStyles.subtitleStyle()),
                  SizedBox(width: 8),
                  const Icon(Icons.circle, size: 5, color: Colors.grey),
                  SizedBox(width: 8),
                  const Icon(Icons.bathtub_outlined, size: 18),
                  SizedBox(width: 8),
                  const Icon(Icons.circle, size: 5, color: Colors.grey),
                  SizedBox(width: 8),
                  Text('$bathrooms', style: AppTextStyles.subtitleStyle()),
                  SizedBox(width: 8),
                  const Icon(Icons.circle, size: 5, color: Colors.grey),
                  SizedBox(width: 8),
                  const Icon(Icons.garage_outlined, size: 18),
                  SizedBox(width: 4),
                  Text('$garages', style: AppTextStyles.subtitleStyle()),
                  SizedBox(width: 8),
                  const Icon(Icons.circle, size: 5, color: Colors.grey),
                  SizedBox(width: 8),
                  const Icon(Icons.square_foot_outlined, size: 18),
                  SizedBox(width: 4),
                  Text(area, style: AppTextStyles.subtitleStyle()),
                ],
              ),
            ),

            SizedBox(height: 10.h),

            // --- Tags row ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Wrap(
                spacing: 8,
                children: tags.map((tag) => _buildTag(tag)).toList(),
              ),
            ),

            SizedBox(height: 10.h),

            // --- Address ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Iconsax.location, size: 18, color: Colors.black54),
                  SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      address,
                      style: AppTextStyles.subtitleStyle(),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 12),

            // --- Interest section ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9F8F8),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF00BFA6),
                      ),
                      padding: const EdgeInsets.all(5),
                      child: const Icon(
                        Iconsax.people5,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '$interestedCount People are interested in this property',
                        style: AppTextStyles.w4s14().copyWith(
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 12),

            // --- Description ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                description,
                style: AppTextStyles.w4s14().copyWith(color: Colors.black),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: GoogleFonts.urbanist(fontSize: 12, fontWeight: FontWeight.w500),
      ),
    );
  }
}
