import 'package:flutter/material.dart';
import 'package:flutter_01/screen/friends_screen.dart';
import 'package:flutter_01/screen/home_screen.dart';
import 'package:flutter_01/screen/marketplace_screen.dart';
import 'package:flutter_01/screen/notification_screen.dart';
import 'package:flutter_01/screen/profile_screen.dart';
import 'package:flutter_01/screen/reel_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int selected_index=0;
  List<Widget>pages=[HomeScreen(),ReelScreen(),FriendsScreen(),MarketplaceScreen(),NotificationScreen(),ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selected_index],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black,
        selectedLabelStyle: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          color: Colors.black,
        ),
        currentIndex: selected_index,
        onTap: (index){
          setState(() {
            selected_index=index;//index is variable
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_collection_outlined),
            label: "Reels",
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.people_alt_outlined),
              label: "Friends"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              label: "Marketplace"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: "Notification",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_pin),
            label: "Profile",
          ),
      ],
      ),


    );
  }
}
