import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:pcmarthq/core/constants/app_theme.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:pcmarthq/core/constants/app_routes.dart';
import 'package:pcmarthq/presentation/screens/onboarding/cubit/onboarding_cubit.dart';
import 'package:pcmarthq/presentation/screens/onboarding/widgets/onboarding_page_widget.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingCubit(),
      child: const OnboardingView(),
    );
  }
}

class OnboardingView extends StatelessWidget {
  const OnboardingView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          return Stack(
            alignment: Alignment.center,
            children: [
              LiquidSwipe(
                pages: state.pages,
                enableSideReveal: true,
                liquidController: state.liquidController,
                onPageChangeCallback:
                    context.read<OnboardingCubit>().onPageChangedCallback,
                slideIconWidget: const Icon(Icons.arrow_back_ios),
                waveType: WaveType.liquidReveal,
                enableLoop: false,

                // fullTransitionValue: 200,
              ),
              Positioned(
                bottom: 60.0,
                child: OutlinedButton(
                  onPressed: () => context
                      .read<OnboardingCubit>()
                      .animateToNextSlide(context),
                  style: ElevatedButton.styleFrom(
                    side: const BorderSide(color: Colors.black26),
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(20),
                    foregroundColor: Colors.white,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(20.0),
                    decoration: const BoxDecoration(
                        color: Color(0xFF272727), shape: BoxShape.circle),
                    child: const Icon(Icons.arrow_forward_ios),
                  ),
                ),
              ),
              Positioned(
                top: 50,
                right: 20,
                child: TextButton(
                  onPressed: () =>
                      context.read<OnboardingCubit>().skip(context),
                  child:
                      const Text("Skip", style: TextStyle(color: Colors.grey)),
                ),
              ),
              // Positioned(
              //   bottom: 50,
              //   child: AnimatedSmoothIndicator(
              //     count: 3,
              //     activeIndex: state.currentPage,
              //     effect: const ExpandingDotsEffect(
              //       activeDotColor: Color(0xff272727),
              //     ),
              //   ),
              // ),
            ],
          );
        },
      ),
    );
  }
}
