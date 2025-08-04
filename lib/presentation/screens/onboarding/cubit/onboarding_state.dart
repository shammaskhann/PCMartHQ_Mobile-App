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
          counterText: '1/3',
          bgColor: const Color(0xFFF8F9FA),
        ),
      ),
      OnBoardingPageWidget(
        model: OnBoardingModel(
          image: 'assets/images/onboarding/onboarding2.png',
          title: 'Build Your Dream PC',
          subTitle:
              'Customize and build your perfect gaming setup with our expert guidance',
          counterText: '2/3',
          bgColor: const Color(0xFFE3F2FD),
        ),
      ),
      OnBoardingPageWidget(
        model: OnBoardingModel(
          image: 'assets/images/onboarding/onboarding3.png',
          title: 'Get Started Today',
          subTitle:
              'Join thousands of gamers who trust PCMartHQ for their builds',
          counterText: '3/3',
          bgColor: const Color(0xFFF3E5F5),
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
