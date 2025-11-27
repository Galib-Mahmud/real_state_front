import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:realstate/core/consts/app_colors.dart';
import 'package:realstate/core/styles/text_styles.dart';
import 'package:realstate/features/favourite/screens/favourite_home_screen.dart';
import 'package:realstate/features/favourite/screens/followed_agents_screen.dart';
import 'package:realstate/features/favourite/screens/map_screen.dart';

class FavScreen extends StatefulWidget {
  const FavScreen({super.key});

  @override
  State<FavScreen> createState() => _FavScreenState();
}

class _FavScreenState extends State<FavScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    FavouriteHomeScreen(),
    MapScreen(),
    FollowedAgentsScreen(),
  ];

  final List<String> _titles = [
    "Your Favorites",
    "Nearby Map",
    "Followed Agents",
  ];

  final List<String> _subtitles = [
    "10 homes",
    "View agents near you",
    "16 agents",
  ];

  void _onIconPressed(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        animateColor: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _titles[_selectedIndex],
              style: AppTextStyles.wbs22().copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              _subtitles[_selectedIndex],
              style: AppTextStyles.buttonTextStyle(),
            ),
          ],
        ),
        actions: [
          Container(
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: Colors.grey),
            ),
            child: Row(
              children: [
                _buildActionIcon(index: 0, icon: Icons.person_2_outlined),
                _buildActionIcon(index: 1, icon: Icons.map_outlined),
                _buildActionIcon(index: 2, icon: Icons.collections_bookmark),
              ],
            ),
          ),
          SizedBox(width: 10.w),
        ],
      ),
      body: _pages[_selectedIndex],
    );
  }

  Widget _buildActionIcon({required int index, required IconData icon}) {
    final bool isSelected = _selectedIndex == index;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: InkWell(
        onTap: () => _onIconPressed(index),
        borderRadius: BorderRadius.circular(50.r),
        child: CircleAvatar(
          backgroundColor: isSelected
              ? AppColors.primaryBlue
              : Colors.transparent,
          radius: 20.r,
          child: Icon(
            icon,
            color: isSelected ? Colors.white : Colors.grey[700],
          ),
        ),
      ),
    );
  }
}
