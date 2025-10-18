import 'package:e_commerse/core/constants/shared_preferences.dart';
import 'package:e_commerse/core/utils/size_config.dart';
import 'package:e_commerse/widgets/custom_text.dart';
import 'package:e_commerse/views/bottom_navigation/bottom_navigation_view.dart';
import 'package:e_commerse/views/auth/login_view.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () async {
      final isLoggedIn = await SharedPrefsData.isLoggedIn();
      if (!mounted) return;
      if (isLoggedIn) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => BottomNavigation()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: CustomText(
          fontSize: sizeHelper.getTextSize(22),
          text: "ShopNest",
          fontWeight: FontWeight.w900,
          textColor: Colors.black,
        ),
      ),
    );
  }
}
