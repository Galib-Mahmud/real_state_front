import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:realstate/features/favourite/screens/map_screen.dart';
import 'package:realstate/features/home/screens/main_home_screen.dart';
import '../../../core/consts/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    MainHomeScreen(),
    MapScreen(),
    Center(child: Text("Coming soon")),
  ];

  void _onIconPressed(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Main page content
          _pages[_selectedIndex],

          /// Action buttons at top right
          Positioned(
            top: 40.h,
            right: 16.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildActionIcon(index: 0, icon: Icons.person_2_outlined),
                  _buildActionIcon(index: 1, icon: Icons.map_outlined),
                  _buildActionIcon(
                    index: 2,
                    icon: Icons.collections_bookmark_outlined,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon({required int index, required IconData icon}) {
    final bool isSelected = _selectedIndex == index;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5),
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
            size: 32,
          ),
        ),
      ),
    );
  }
}
