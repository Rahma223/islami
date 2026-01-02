import 'package:flutter/material.dart';
import 'package:islami/features/onboarding/model/onboarding_model.dart';

class OnboardingViewModel extends ChangeNotifier {
  final PageController pageController = PageController();
  int currentIndex = 0;

  final List<OnboardingModel> pages = [
    OnboardingModel(
      image: 'assets/images/Frame 3.png',
      title: 'Welcome To Islami App',
      subtitle: '',
    ),
    OnboardingModel(
      image: 'assets/images/Frame 3 (1).png',
      title: 'Welcome To Islami',
      subtitle: 'We Are Very Excited To Have You In Our Community',
    ),
    OnboardingModel(
      image: 'assets/images/welcome.png',
      title: 'Reading the Quran',
      subtitle: 'Read, and your Lord is the Most Generous',
    ),
    OnboardingModel(
      image: 'assets/images/bearish.png',
      title: 'Bearish',
      subtitle: 'Praise the name of your Lord, the Most High',
    ),
    OnboardingModel(
      image: 'assets/images/radio.png',
      title: 'Holy Quran Radio',
      subtitle:
          'You can listen to the Holy Quran Radio through the application for free and easily',
    ),
  ];

  void changePage(int index) {
    currentIndex = index;
    notifyListeners();
  }
}
