import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:pcmarthq/core/constants/app_theme.dart';
import 'package:pcmarthq/presentation/screens/home/home_screen.dart';
import 'package:pcmarthq/presentation/screens/onboarding/widgets/onboarding_page_widget.dart';
import 'package:pcmarthq/presentation/screens/onboarding/models/onboarding_model.dart';

part 'onboarding_cubit.freezed.dart';
part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(OnboardingState.initial());

  void onPageChangedCallback(int activePageIndex) {
    emit(state.copyWith(currentPage: activePageIndex));
  }

  void skip(context) {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => const HomeScreen()));
  }

  void animateToNextSlide(context) {
    int nextPage = state.liquidController.currentPage + 1;
    if (nextPage < state.pages.length) {
      state.liquidController.animateToPage(page: nextPage);
    } else {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => const HomeScreen()));
    }
  }
}
