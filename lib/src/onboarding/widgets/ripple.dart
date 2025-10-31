import 'package:flutter/material.dart';

import '../../core/color_manager.dart';


class Ripple extends StatelessWidget {
  final double radius;

  const Ripple({super.key, required this.radius});

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;

    return Positioned(
      left: screenWidth / 2 - radius,
      bottom: 2 * 32 - radius,
      child: Container(
        width: 2 * radius,
        height: 2 * radius,
        decoration: BoxDecoration(shape: BoxShape.circle, color: ColorManager.primaryColor),
      ),
    );
  }
}
