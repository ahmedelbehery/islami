import 'package:flutter/material.dart';
import 'package:islami/common/app_conts.dart';
import 'package:islami/theme/app_colors.dart';
import 'package:islami/widgets/main_header.dart';
import 'package:islami/screens/main_layer.dart';

class IntroScreens extends StatefulWidget {
  static const String routeName = "intro";

  const IntroScreens({super.key});

  @override
  State<IntroScreens> createState() => _IntroScreensState();
}

class _IntroScreensState extends State<IntroScreens> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_IntroData> _pages = [
    _IntroData(
      image: "assets/intro/1.png",
      title: "Welcome To Islami App",
      subtitle: "",
    ),
    _IntroData(
      image: "assets/intro/2.png",
      title: "Welcome To Islami",
      subtitle: "We Are Very Excited To Have You In Our Community",
    ),
    _IntroData(
      image: "assets/intro/3.png",
      title: "Reading the Quran",
      subtitle: "Read, and your Lord is the Most Generous",
    ),
    _IntroData(
      image: "assets/intro/4.png",
      title: "Bearish",
      subtitle: "Praise the name of your Lord, the Most High",
    ),
    _IntroData(
      image: "assets/intro/5.png",
      title: "Holy Quran Radio",
      subtitle: "Listen to the Holy Quran Radio for free and easily",
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: SafeArea(
        child: Column(
          children: [
            const MainHeader(),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        page.image,
                        width: 400,
                        height: 415,
                        color: AppColors.goldColor,
                        fit: BoxFit.fill,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        page.title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.goldColor,
                          fontFamily: AppConsts.fontFamily
                        ),
                      ),
                      const SizedBox(height:60),
                      Text(
                        page.subtitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.goldColor,
                          fontFamily: AppConsts.fontFamily,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Button
                  _currentPage > 0
                      ? TextButton(
                    onPressed: _previousPage,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.goldColor,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    child: const Text("Back"),
                  )
                      : const SizedBox(width: 80),

                  Row(
                    children: List.generate(
                      _pages.length,
                          (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == index ? 14 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? AppColors.goldColor : Colors.grey,
                          borderRadius: BorderRadius.circular(0),
                        ),
                      ),
                    ),
                  ),

                  _currentPage == _pages.length - 1
                      ? TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, MainLayer.routeName);
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.goldColor,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    child: const Text("Finish"),
                  )
                      : TextButton(
                    onPressed: _nextPage,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.goldColor,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    child: const Text("Next"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroData {
  final String image;
  final String title;
  final String subtitle;

  _IntroData({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}
