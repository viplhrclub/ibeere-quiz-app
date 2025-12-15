import 'package:flutter/material.dart';
import 'package:flutterquiz/core/theme/app_theme.dart';
import 'package:flutterquiz/core/theme/gradients.dart';
import 'package:flutterquiz/ui/widgets/decorative_elements.dart';

class OnboardingScreenNew extends StatefulWidget {
  const OnboardingScreenNew({super.key});

  @override
  State<OnboardingScreenNew> createState() => _OnboardingScreenNewState();
}

class _OnboardingScreenNewState extends State<OnboardingScreenNew> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: 'Test Your Knowledge',
      description: 'Challenge yourself with a variety of quizzes !',
      imagePath: 'assets/images/onboarding_a.svg',
      buttonText: 'Next',
    ),
    OnboardingData(
      title: 'The Ultimate Quiz Challenge',
      description: 'Think you\'re a genius ? Prove it with our Challenge quizzes !',
      imagePath: 'assets/images/onboarding_b.svg',
      buttonText: 'Next',
      isDark: true,
    ),
    OnboardingData(
      title: 'Get Ready to Quiz',
      description: 'Discover exciting Quiz categories and improve your Skill !',
      imagePath: 'assets/images/onboarding_c.svg',
      buttonText: 'Get Started',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
    }
  }

  void _skip() {
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              return _buildOnboardingPage(_pages[index]);
            },
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(IbeereSpacing.xl),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildPageIndicator(),
                      if (_currentPage < _pages.length - 1)
                        TextButton(
                          onPressed: _skip,
                          child: Text(
                            'Skip',
                            style: TextStyle(
                              color: _pages[_currentPage].isDark
                                  ? Colors.white.withOpacity(0.7)
                                  : IbeereColors.gray500,
                              fontSize: IbeereTypography.base,
                              fontWeight: IbeereTypography.medium,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      children: List.generate(
        _pages.length,
        (index) => Container(
          margin: const EdgeInsets.only(right: IbeereSpacing.sm),
          width: index == _currentPage ? 32 : 10,
          height: 10,
          decoration: BoxDecoration(
            color: index == _currentPage
                ? (_pages[_currentPage].isDark
                    ? Colors.white
                    : IbeereColors.primary)
                : (_pages[_currentPage].isDark
                    ? Colors.white.withOpacity(0.3)
                    : IbeereColors.gray300),
            borderRadius: BorderRadius.circular(IbeereBorderRadius.full),
          ),
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingData data) {
    return Container(
      decoration: BoxDecoration(
        gradient: data.isDark
            ? const LinearGradient(
                colors: [Color(0xFF1E3A5F), Color(0xFF2D4A6F)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )
            : null,
        color: data.isDark ? null : IbeereColors.background,
      ),
      child: ConfettiBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: IbeereSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                Container(
                  height: 350,
                  child: data.imagePath.endsWith('.svg')
                      ? Image.asset(
                          data.imagePath,
                          errorBuilder: (context, error, stackTrace) {
                            return _buildPlaceholderIllustration(data.isDark);
                          },
                        )
                      : _buildPlaceholderIllustration(data.isDark),
                ),
                const Spacer(),
                Text(
                  data.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: IbeereTypography.xxxl,
                    fontWeight: IbeereTypography.bold,
                    color: data.isDark ? Colors.white : IbeereColors.gray800,
                    fontFamily: IbeereTypography.fontFamily,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: IbeereSpacing.lg),
                Text(
                  data.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: IbeereTypography.base,
                    color:
                        data.isDark ? Colors.white70 : IbeereColors.gray600,
                    fontFamily: IbeereTypography.fontFamily,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: IbeereSpacing.xxxl),
                GradientButton(
                  text: data.buttonText,
                  onPressed: _nextPage,
                  height: 56,
                  width: 250,
                  gradient: IbeereGradients.pink,
                ),
                const SizedBox(height: IbeereSpacing.xxxl),
                Container(
                  height: 60,
                  child: Image.asset(
                    'assets/config/app_logo.svg',
                    errorBuilder: (context, error, stackTrace) {
                      return Text(
                        'Ìbéèré',
                        style: TextStyle(
                          fontSize: IbeereTypography.xxl,
                          fontWeight: IbeereTypography.bold,
                          color:
                              data.isDark ? Colors.white : IbeereColors.primary,
                          fontFamily: IbeereTypography.fontFamily,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: IbeereSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholderIllustration(bool isDark) {
    return Center(
      child: Icon(
        Icons.quiz,
        size: 200,
        color: isDark ? Colors.white.withOpacity(0.3) : IbeereColors.gray300,
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final String imagePath;
  final String buttonText;
  final bool isDark;

  OnboardingData({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.buttonText,
    this.isDark = false,
  });
}
