import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pcmarthq/presentation/cubit/theme_cubit.dart';

part 'theme_mode_button_state.dart';
part 'theme_mode_button_cubit.freezed.dart';

class ThemeModeButtonCubit extends Cubit<ThemeModeButtonState> {
  final ThemeCubit themeCubit;

  ThemeModeButtonCubit(this.themeCubit)
      : super(const ThemeModeButtonState.initial()) {
    // Listen to theme changes
    themeCubit.stream.listen((themeState) {
      emit(ThemeModeButtonState.changeTheme(themeState.isDarkMode));
    });
  }

  void toggleTheme() {
    themeCubit.toggleTheme();
  }

  void setThemeMode(bool isDarkMode) {
    themeCubit.setDarkMode(isDarkMode);
  }

  bool get isDarkMode {
    return themeCubit.state.isDarkMode;
  }
}
