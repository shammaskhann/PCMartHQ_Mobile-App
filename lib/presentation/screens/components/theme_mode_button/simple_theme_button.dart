import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pcmarthq/dependencies/injector.dart';
import 'package:pcmarthq/presentation/screens/components/theme_mode_button/cubit/theme_mode_button_cubit.dart';

class SimpleThemeButton extends StatelessWidget {
  final double? iconSize;
  final Color? iconColor;

  const SimpleThemeButton({
    super.key,
    this.iconSize,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ThemeModeButtonCubit>(),
      child: BlocBuilder<ThemeModeButtonCubit, ThemeModeButtonState>(
        builder: (context, state) {
          final cubit = getIt<ThemeModeButtonCubit>();
          final isDarkMode = state.when(
            initial: () => cubit.isDarkMode,
            changeTheme: (isDark) => isDark,
          );

          return IconButton(
            onPressed: () => cubit.toggleTheme(),
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              size: iconSize ?? 24,
              color: iconColor ?? Theme.of(context).iconTheme.color,
            ),
          );
        },
      ),
    );
  }
}
