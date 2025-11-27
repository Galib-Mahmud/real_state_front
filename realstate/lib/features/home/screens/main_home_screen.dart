import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:realstate/core/consts/app_colors.dart';
import 'package:realstate/core/consts/image_consts.dart';
import 'package:realstate/core/styles/text_styles.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:realstate/routes/routes_name.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 25.h),
              Align(
                alignment: AlignmentDirectional.topStart,
                child: Text(
                  "Welcome Back,\nClara",
                  style: AppTextStyles.buttonTextStyle().copyWith(fontSize: 24),
                ),
              ),
              SizedBox(height: 20.h),

              /// 🔹 Horizontal scroll with agent stories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  spacing: 20,
                  children: [
                    Column(
                      spacing: 5.h,
                      children: [
                        CircleAvatar(
                          radius: 25.r,
                          backgroundColor: AppColors.primaryBlue,
                          child: const Icon(Icons.search, color: Colors.white),
                        ),
                        Text("Explore Agents", style: AppTextStyles.w5s14()),
                      ],
                    ),

                    for (int i = 0; i < 5; i++)
                      HomeAgentStoryCard(
                        image: ImageConst.onboardingBg,
                        name: "Sarah",
                        onPress: () {
                          Get.toNamed(RoutesName.story);
                        },
                      ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              /// 🔹 Search Field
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
                        hintText: "Type an area",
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

              const PropertySwipeScreen(),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeAgentStoryCard extends StatelessWidget {
  final String image;
  final String name;
  final VoidCallback onPress;

  const HomeAgentStoryCard({
    super.key,
    required this.image,
    required this.name,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Column(
        spacing: 5.h,
        children: [
          Container(
            padding: EdgeInsets.all(2.dm),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black),
            ),
            child: Container(
              height: 40.h,
              width: 40.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(image: AssetImage(image)),
              ),
            ),
          ),
          Text(name, style: AppTextStyles.w5s14()),
        ],
      ),
    );
  }
}

class PropertySwipeScreen extends StatefulWidget {
  const PropertySwipeScreen({super.key});

  @override
  State<PropertySwipeScreen> createState() => _PropertySwipeScreenState();
}

class _PropertySwipeScreenState extends State<PropertySwipeScreen>
    with SingleTickerProviderStateMixin {
  final CardSwiperController controller = CardSwiperController();
  CardSwiperDirection? swipeDirection;
  bool isSwiping = false;
  bool showSwipeHint = true;

  late AnimationController _hintController;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _slideAnimation;

  final List<Map<String, dynamic>> properties = [
    {
      'image': 'https://picsum.photos/600/400?image=1060',
      'price': '€692,000',
      'type': 'Apartment',
      'beds': 2,
      'baths': 3,
      'size': '822 sqft',
      'address': '3284 Skyview Lane, WA 98001',
      'isFav': false,
    },
    {
      'image': 'https://picsum.photos/600/400?image=1055',
      'price': '€820,000',
      'type': 'Villa',
      'beds': 3,
      'baths': 4,
      'size': '1050 sqft',
      'address': '212 Ocean Ave, CA 90001',
      'isFav': false,
    },
    {
      'image': 'https://picsum.photos/600/400?image=1045',
      'price': '€575,000',
      'type': 'Penthouse',
      'beds': 2,
      'baths': 2,
      'size': '950 sqft',
      'address': '54 Palm Drive, FL 33010',
      'isFav': false,
    },
  ];

  @override
  void initState() {
    super.initState();

    _hintController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _opacityAnimation =
        TweenSequence([
          TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 50),
          TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 50),
        ]).animate(
          CurvedAnimation(parent: _hintController, curve: Curves.easeInOut),
        );

    _slideAnimation =
        TweenSequence([
          TweenSequenceItem(
            tween: Tween(
              begin: const Offset(0.1, 0),
              end: const Offset(-0.1, 0),
            ),
            weight: 50,
          ),
          TweenSequenceItem(
            tween: Tween(
              begin: const Offset(-0.1, 0),
              end: const Offset(0.1, 0),
            ),
            weight: 50,
          ),
        ]).animate(
          CurvedAnimation(parent: _hintController, curve: Curves.easeInOut),
        );

    _hintController.repeat(reverse: true);

    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() => showSwipeHint = false);
        _hintController.stop();
      }
    });
  }

  @override
  void dispose() {
    _hintController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 24.h),
        if (showSwipeHint)
          FadeTransition(
            opacity: _opacityAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.thumb_down_alt_outlined),
                      SizedBox(width: 16.w),
                      const Text("Swipe Left  ❌  or  ✅  Right"),
                      SizedBox(width: 16.w),
                      const Icon(Icons.thumb_up_alt_outlined),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "Swipe to explore properties",
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
        SizedBox(height: 24.h),

        /// 🔹 Property Swiper
        SizedBox(
          height: 400.h,
          width: 500.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CardSwiper(
                controller: controller,
                cardsCount: properties.length,
                backCardOffset: const Offset(-40, 0),
                isLoop: true,
                allowedSwipeDirection: const AllowedSwipeDirection.only(
                  left: true,
                  right: true,
                ),
                onSwipeDirectionChange:
                    (horizontalDirection, verticalDirection) {
                      setState(() => swipeDirection = horizontalDirection);
                    },
                onSwipe: (previousIndex, currentIndex, direction) {
                  setState(() {
                    isSwiping = false;
                    swipeDirection = null;
                  });
                  return true;
                },
                cardBuilder:
                    (
                      BuildContext context,
                      int index,
                      int horizontalOffsetPercentage,
                      int verticalOffsetPercentage,
                    ) {
                      return buildCard(properties[index]);
                    },
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 🏡 Card UI
  Widget buildCard(Map<String, dynamic> property) {
    return GestureDetector(
      onTap: () => Get.toNamed(RoutesName.propertyDetails),
      child: Material(
        borderRadius: BorderRadius.circular(20.r),
        elevation: 8,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 Image
              SizedBox(
                height: 250,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(property['image'], fit: BoxFit.cover),
                    Positioned(
                      top: 16.h,
                      right: 16.w,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            property['isFav'] = !(property['isFav'] ?? false);
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            property['isFav']
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: property['isFav']
                                ? Colors.red
                                : Colors.black,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// 🔹 Details
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(property['price'], style: AppTextStyles.wbs22()),
                    SizedBox(height: 4.h),
                    Text(property['type'], style: AppTextStyles.hintStyle()),
                    SizedBox(height: 8.h),

                    Row(
                      children: [
                        const Icon(Icons.bed_outlined, size: 18),
                        SizedBox(width: 4.w),
                        Text(
                          '${property['beds']}',
                          style: AppTextStyles.w4s14(),
                        ),
                        SizedBox(width: 12.w),
                        const Icon(Icons.bathtub_outlined, size: 18),
                        SizedBox(width: 4.w),
                        Text(
                          '${property['baths']}',
                          style: AppTextStyles.w4s14(),
                        ),
                        SizedBox(width: 12.w),
                        const Icon(Icons.square_foot, size: 18),
                        SizedBox(width: 4.w),
                        Text(property['size'], style: AppTextStyles.w4s14()),
                      ],
                    ),

                    SizedBox(height: 8.h),
                    Text(property['address'], style: AppTextStyles.w4s14()),
                    SizedBox(height: 12.h),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            onPressed: () {},
                            icon: const Icon(
                              Icons.message,
                              size: 18,
                              color: Colors.white,
                            ),
                            label: Text(
                              'Message',
                              style: AppTextStyles.buttonTextStyle().copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            onPressed: () {},
                            icon: const Icon(
                              Icons.call,
                              color: Colors.white,
                              size: 18,
                            ),
                            label: Text(
                              'Call',
                              style: AppTextStyles.buttonTextStyle().copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
