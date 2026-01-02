import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/features/onboarding/viewmodel/onboarding_viewmodel.dart';
import 'package:islami/features/sebha/view/sebha_view.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final viewModel = OnboardingViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.only(top: 60),
              child: Image.asset(
                "assets/images/Group 31.png",
                fit: BoxFit.contain,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: PageView.builder(
              controller: viewModel.pageController,
              itemCount: viewModel.pages.length,
              onPageChanged: (index) {
                setState(() {
                  viewModel.changePage(index);
                });
              },

              itemBuilder: (context, index) {
                final page = viewModel.pages[index];
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(page.image, height: 300),
                    const SizedBox(height: 30),
                    Text(
                      page.title,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      page.subtitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    if (viewModel.currentIndex > 0) {
                      viewModel.pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: const Text(
                    'Back',
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),

                Row(
                  children: List.generate(
                    viewModel.pages.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: viewModel.currentIndex == index ? 12 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: viewModel.currentIndex == index
                            ? AppColors.primary
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    if (viewModel.currentIndex == viewModel.pages.length - 1) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const TasbeehScreen()),
                      );
                    } else {
                      viewModel.pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(
                    viewModel.currentIndex == viewModel.pages.length - 1
                        ? 'Finish'
                        : 'Next',
                    style: const TextStyle(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
