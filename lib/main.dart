import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pcmarthq/core/constants/app_routes.dart';
import 'package:pcmarthq/core/constants/app_theme.dart';
import 'package:pcmarthq/core/routes/generate_routes.dart';
import 'package:pcmarthq/dependencies/injector.dart';
import 'package:pcmarthq/presentation/cubit/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initInjectedDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return ScreenUtilInit(
          designSize: Size(constraints.maxWidth, constraints.maxHeight),
          builder: (context, child) {
            return BlocProvider(
                create: (_) => ThemeCubit(),
                child: BlocBuilder<ThemeCubit, ThemeState>(
                    builder: (context, state) {
                  return MaterialApp(
                    theme: AppTheme.lightTheme,
                    darkTheme: AppTheme.darkTheme,
                    themeMode:
                        state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
                    debugShowCheckedModeBanner: false,
                    onGenerateRoute: GenerateRoutes().onGenerateRoute,
                    initialRoute: RoutesConstant.splash,
                  );
                }));
          });
    });
  }
}
