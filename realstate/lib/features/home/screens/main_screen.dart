import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:realstate/features/ai/screens/ai_message_history_screen.dart';
import 'package:realstate/features/favourite/screens/fav_screen.dart';
import 'package:realstate/features/home/screens/home_screen.dart';
import 'package:realstate/features/message/screens/all_chats_screen.dart';
import 'package:realstate/features/profile/screens/user_profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;


  final List<Widget> _pages = const [
    HomeScreen(),
    FavScreen(),
    AiMessageHistoryScreen(),
    AllChatsScreen(),
    UserProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: (value) => setState(() {
          _currentIndex = value;
        }),
        items: [
          BottomNavigationBarItem(
            icon: Icon(_currentIndex == 0 ? Iconsax.home1 : Iconsax.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(_currentIndex == 1 ? Iconsax.heart5 : Iconsax.heart),
            label: 'Favourite',
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              backgroundColor: Colors.yellow,
              minRadius: 25.r,
              child: Icon(
                _currentIndex == 2
                    ? Icons.auto_awesome
                    : Icons.auto_awesome_outlined,
              ),
            ),
            label: 'AI',
          ),
          BottomNavigationBarItem(
            icon: Icon(_currentIndex == 3 ? Iconsax.message5 : Iconsax.message),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _currentIndex == 4
                  ? CupertinoIcons.person_fill
                  : CupertinoIcons.person,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
