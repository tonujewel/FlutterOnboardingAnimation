import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../model/onboard_model.dart';

class OnboardingItemWidget extends StatefulWidget {
  const OnboardingItemWidget({super.key, required this.data});

  final OnBoardModel data;

  @override
  State<OnboardingItemWidget> createState() => _OnboardingItemWidgetState();
}

class _OnboardingItemWidgetState extends State<OnboardingItemWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _fadeImage;
  late Animation<Offset> _slideImage;

  late Animation<double> _fadeTitle;
  late Animation<double> _scaleTitle;

  late Animation<double> _fadeSubTitle;
  late Animation<Offset> _slideSubTitle;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));

    _fadeImage = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );
    _slideImage = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _fadeTitle = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 0.8, curve: Curves.easeOut),
    );
    _scaleTitle = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.8, curve: Curves.easeOutBack),
      ),
    );

    _fadeSubTitle = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
    );
    _slideSubTitle = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final data = widget.data;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        FadeTransition(
          opacity: _fadeImage,
          child: SlideTransition(
            position: _slideImage,
            child: SvgPicture.asset(data.imgPath, height: size.height * .5),
          ),
        ),

        // TODO:: If you want to use image instead of svg
        
        // FadeTransition(
        //   opacity: _fadeImage,
        //   child: SlideTransition(
        //     position: _slideImage,
        //     child: Image.asset(data.imgPath, height: size.height * .5),
        //   ),
        // ),

        const SizedBox(height: 16),

        FadeTransition(
          opacity: _fadeTitle,
          child: ScaleTransition(
            scale: _scaleTitle,
            child: Text(
              data.title,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF323947), fontSize: 24, fontWeight: FontWeight.w600),
            ),
          ),
        ),

        SizedBox(height: size.height * 0.04),

        FadeTransition(
          opacity: _fadeSubTitle,
          child: SlideTransition(
            position: _slideSubTitle,
            child: Text(
              data.subTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFFA3A3A3), fontSize: 16, fontWeight: FontWeight.w400),
            ),
          ),
        ),
      ],
    );
  }
}
