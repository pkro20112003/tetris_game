import 'package:flutter/widgets.dart';
import 'package:tetris_game/shared/utils/app_sizes.dart';

class Pixel extends StatelessWidget {
  final Color color;

  const Pixel({required this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(AppSizes.s1),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSizes.s4),
      ),
    );
  }
}
