import 'package:flutter/material.dart';
import 'package:pcmarthq/presentation/screens/components/theme_mode_button/simple_theme_button.dart';

class SearchBoxAndFavouriteWidget extends StatefulWidget {
  const SearchBoxAndFavouriteWidget({super.key});

  @override
  State<SearchBoxAndFavouriteWidget> createState() =>
      _SearchBoxAndFavouriteWidgetState();
}

class _SearchBoxAndFavouriteWidgetState
    extends State<SearchBoxAndFavouriteWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SimpleThemeButton(),
      ],
    );
  }
}
