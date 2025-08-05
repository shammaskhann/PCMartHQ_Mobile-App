part of 'onboarding_cubit.dart';

@freezed
class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    required int currentPage,
    required List<Widget> pages,
    required LiquidController liquidController,
  }) = _OnboardingState;

  factory OnboardingState.initial() {
    final liquidController = LiquidController();

    final pages = [
      OnBoardingPageWidget(
        model: OnBoardingModel(
          image: 'assets/images/onboarding/onboarding1.png',
          title: 'Welcome to PCMartHQ',
          subTitle:
              'Your ultimate destination for gaming PC components and builds',
          counterText: '',
          bgColor: const Color(0xFF0F1A2F), // Deep space blue
          // textColor: Colors.white,
          // accentColor: const Color(0xFF4A4AE8), // Electric blue
        ),
      ),
      OnBoardingPageWidget(
        model: OnBoardingModel(
          image: 'assets/images/onboarding/onboarding2.png',
          title: 'Build Your Dream PC',
          subTitle:
              'Customize and build your perfect gaming setup with our expert guidance',
          counterText: '',
          bgColor: const Color(0xFF1A1B2F), // Dark indigo
          // textColor: Colors.white,
          // accentColor: const Color(0xFF03DAC6), // Teal accent
        ),
      ),
      OnBoardingPageWidget(
        model: OnBoardingModel(
          image: 'assets/images/onboarding/onboarding3.png',
          title: 'Get Started Today',
          subTitle:
              'Join thousands of gamers who trust PCMartHQ for their builds',
          counterText: '',
          bgColor: const Color(0xFF1F1D2C), // Dark purple
          // textColor: Colors.white,
          // accentColor: const Color(0xFFFF6B8B), // Pink accent
        ),
      ),
    ];

    return OnboardingState(
      currentPage: 0,
      pages: pages,
      liquidController: liquidController,
    );
  }
}
