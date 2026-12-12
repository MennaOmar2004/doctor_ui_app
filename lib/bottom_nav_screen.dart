import 'package:doctor_ui/home_screen.dart';
import 'package:doctor_ui/select_date_time_screen.dart';
import 'package:flutter/material.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int currentInex = 0;
  List<Widget> screens = [
    HomeScreen(),
    SelectDateTimeScreen(),
    HomeScreen(),
    HomeScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentInex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentInex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xff53B175),
        unselectedItemColor: Colors.black,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        iconSize: 21,
        onTap: (index) {
          setState(() {
            currentInex = index;
          });
        },

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            activeIcon: Container(
              padding: EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: Color(0xFF5A88C6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.home_outlined, color: Colors.white),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.watch_later_outlined),
            activeIcon: Container(
              padding: EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: Color(0xFF5A88C6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.watch_later_outlined, color: Colors.white),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            activeIcon: Container(
              padding: EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: Color(0xFF5A88C6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.message, color: Colors.white),
            ),
            label: ""
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Container(
              padding: EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: Color(0xFF5A88C6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.person_outline, color: Colors.white),
            ),
            label: ""
          ),
        ],
      ),
    );
  }
}
