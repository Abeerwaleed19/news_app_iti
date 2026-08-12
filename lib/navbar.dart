import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'buttonsearch.dart';
import 'home.dart';

class NavScreen extends StatefulWidget {
  const NavScreen({super.key});

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  int index = 0;
  List<Widget> screen = [HomeScreens(), searchAction()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[index],
      bottomNavigationBar: CurvedNavigationBar(
        color: Color(0xff001F3F),
        backgroundColor: Colors.white,
        buttonBackgroundColor: Color(0xffFFA500),
        items: const [
          Icon(Icons.home_outlined, color: Colors.white),
          Icon(Icons.search, color: Colors.white),
        ],
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
      ),
    );
  }
}
