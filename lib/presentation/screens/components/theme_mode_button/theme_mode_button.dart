import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pcmarthq/dependencies/injector.dart';
import 'package:pcmarthq/presentation/screens/components/theme_mode_button/cubit/theme_mode_button_cubit.dart';

class ThemeModeButton extends StatelessWidget {
  final double? size;
  final Color? iconColor;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const ThemeModeButton({
    super.key,
    this.size,
    this.iconColor,
    this.backgroundColor,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ThemeModeButtonCubit>(),
      child: BlocBuilder<ThemeModeButtonCubit, ThemeModeButtonState>(
        builder: (context, state) {
          final cubit = context.read<ThemeModeButtonCubit>();
          final isDarkMode = state.when(
            initial: () => cubit.isDarkMode,
            changeTheme: (isDark) => isDark,
          );

          return Container(
            decoration: BoxDecoration(
              color: backgroundColor ?? Theme.of(context).cardColor,
              borderRadius: borderRadius ?? BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: borderRadius ?? BorderRadius.circular(12),
                onTap: () => cubit.toggleTheme(),
                child: Padding(
                  padding: padding ?? const EdgeInsets.all(12),
                  child: Icon(
                    isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    size: size ?? 24,
                    color: iconColor ?? Theme.of(context).iconTheme.color,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
