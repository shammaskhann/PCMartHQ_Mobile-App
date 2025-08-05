import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'theme_state.dart';
part 'theme_cubit.freezed.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState(isDarkMode: true));

  void toggleTheme() => emit(state.copyWith(isDarkMode: !state.isDarkMode));
  void setDarkMode(bool value) => emit(state.copyWith(isDarkMode: value));
}
