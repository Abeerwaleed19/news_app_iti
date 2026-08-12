import 'package:flutter/material.dart';

import 'login.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    _navigateToWelcome();
  }

  void _navigateToWelcome() {
    Future.delayed(const Duration(seconds: 10), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const Login(),
        ),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff001F3F),
      body: Center(
        child: Row(
          children: [
            Image.asset(
              'assets/images/insight.png',
              height: 209,
              width: 166.58,
            ),
            Text(
              "INSIGHT",
              style: TextStyle(
                fontSize: 31,
                fontWeight: FontWeight.w700,
                color: Color(0xffFFA500),
              ),
            ),
            Text(
              " 360°",
              style: TextStyle(
                fontSize: 31,
                fontWeight: FontWeight.w700,
                color: Color(0xffFFFFFF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
