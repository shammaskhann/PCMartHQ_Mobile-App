import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pcmarthq/core/constants/app_theme.dart';
import 'package:pcmarthq/presentation/screens/home/cubit/home_cubit.dart';
import 'package:pcmarthq/presentation/screens/home/widget/SearchBox&FavouriteWidget.dart';
import 'package:pcmarthq/presentation/screens/home/widget/location_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        'PcMartHQ',
                        style: AppTextTheme.titleLarge
                            .copyWith(color: lightPrimary),
                      ),
                    ),
                    const LocationWidget(),
                    const SearchBoxAndFavouriteWidget(),
                  ]),
            );
          },
        ),
      ),
    );
  }
}
