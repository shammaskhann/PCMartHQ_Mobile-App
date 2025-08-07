part of 'theme_mode_button_cubit.dart';

@freezed
class ThemeModeButtonState with _$ThemeModeButtonState {
  const factory ThemeModeButtonState.initial() = _Initial;
  const factory ThemeModeButtonState.changeTheme(bool isDarkMode) = changeTheme;
}
