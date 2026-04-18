import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/common/notifications.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/screens/login/login_ui_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnBoardingScreen extends StatefulWidget {
  static const route = "/boarding";

  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  double scale = 0;

  final List<Map<String, String>> _onboardingData = [
    {"image": "assets/boarding_01.png", "title": "Book Rides with Ease", "description": "Request rides quickly and get moving faster with Kudum’s simple booking process."},
    {"image": "assets/boarding_01.png", "title": "On-Demand Services", "description": "Need a driver for specific services? Book on-demand and get personalized support."},
    {"image": "assets/boarding_01.png", "title": "Find Nearby Drivers", "description": "Connect with the closest drivers for faster pickups and better service."},
  ];

  @override
  void initState() {
    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() {
        scale = 1;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: AnimatedOpacity(
          opacity: scale,
          duration: const Duration(milliseconds: 500),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Image Section
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _onboardingData.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Image.asset(
                      _onboardingData[index]["image"]!,
                      fit: BoxFit.fitHeight,
                      width: double.infinity,
                    );
                  },
                ),
              ),
              // Bottom Text Section with Animation
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        _onboardingData[_currentPage]["title"]!,
                        key: ValueKey<String>(_onboardingData[_currentPage]["title"]!),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        _onboardingData[_currentPage]["description"]!,
                        key: ValueKey<String>(_onboardingData[_currentPage]["description"]!),
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        SharedPreferences.getInstance().then((prefs) {
                          prefs.setBool("isFirstTime", false);
                          if (context.mounted) {
                            context.pushReplacement(LoginUiScreen.route);
                          }
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        "Get Started",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _onboardingData.length,
                        (index) => buildDot(index, context),
                      ),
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

  Widget buildDot(int index, BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 5),
      height: 8,
      width: _currentPage == index ? 24 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index ? kPrimaryColor : Colors.grey,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
