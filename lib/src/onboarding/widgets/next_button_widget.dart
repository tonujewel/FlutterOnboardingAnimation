import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/color_manager.dart';

class NextButtonWidget extends StatelessWidget {
  const NextButtonWidget({super.key, required this.onTap});

  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      padding: EdgeInsets.all(16),
      elevation: 1.0,
      shape: CircleBorder(),
      fillColor: Colors.white,
      onPressed: onTap,
      child: SvgPicture.asset(
        "assets/svgs/angle-right.svg",
        colorFilter: ColorFilter.mode(ColorManager.primaryColor, BlendMode.srcIn),
      ),
    );
  }
}
