import 'dart:math';

import 'package:flutter/material.dart';

import '../../home/home_view.dart';
import '../data/onboarding_data.dart';
import '../widgets/next_button_widget.dart';
import '../widgets/onboarding_item_widget.dart';
import '../widgets/onboarding_page_indicator.dart';
import '../widgets/ripple.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> with TickerProviderStateMixin {
  late AnimationController _pageIndicatorAnimationController;
  late PageController _pageViewController;
  late AnimationController _rippleAnimationController;

  late Animation<double> _pageIndicatorAnimation;
  late Animation<double> _rippleAnimation;

  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageViewController = PageController();
    _pageIndicatorAnimationController = AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    _rippleAnimationController = AnimationController(vsync: this, duration: Duration(milliseconds: 600));

    _rippleAnimation = Tween<double>(begin: 0.0, end: 0.0).animate(_rippleAnimationController);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final screenHeight = MediaQuery.of(context).size.height;

      setState(() {
        _rippleAnimation = Tween<double>(
          begin: 0.0,
          end: screenHeight,
        ).animate(CurvedAnimation(parent: _rippleAnimationController, curve: Curves.easeIn));
      });
    });

    _setPageIndicatorAnimation();
  }

  @override
  void dispose() {
    _pageIndicatorAnimationController.dispose();
    _rippleAnimationController.dispose();
    _pageViewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: size.height * 0.1),
              Expanded(
                child: PageView(
                  physics: NeverScrollableScrollPhysics(),
                  controller: _pageViewController,
                  children: List.generate(OnboardingData.listData.length, (index) {
                    return OnboardingItemWidget(data: OnboardingData.listData[index]);
                  }),
                ),
              ),
              AnimatedBuilder(
                animation: _pageIndicatorAnimation,
                child: NextButtonWidget(
                  isLasStep: _currentPage == OnboardingData.listData.length,
                  onTap: () {
                    buttonOnTap();
                  },
                ),
                builder: (BuildContext con, Widget? child) {
                  return OnboardingPageIndicator(
                    angle: _pageIndicatorAnimation.value,
                    currentPage: _currentPage,
                    totalPages: OnboardingData.listData.length,
                    child: child,
                  );
                },
              ),
              SizedBox(height: size.height * 0.06),
            ],
          ),
          AnimatedBuilder(
            animation: _rippleAnimation,
            builder: (_, Widget? child) {
              return Ripple(radius: _rippleAnimation.value);
            },
          ),
        ],
      ),
    );
  }

  Future<void> _goToLogin() async {
    await _rippleAnimationController.forward();

    // ignore: use_build_context_synchronously
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeView()));
  }

  void buttonOnTap() {
    _currentPage++;

    if (_currentPage == OnboardingData.listData.length) {
      _goToLogin();
    } else {
      setState(() {
        if (_currentPage.isEven) {
          _setPageIndicatorAnimation(isClockwiseAnimation: false);
        } else {
          _setPageIndicatorAnimation(isClockwiseAnimation: true);
        }

        _pageIndicatorAnimationController.forward();
        _pageViewController.nextPage(duration: Duration(milliseconds: 600), curve: Curves.easeIn);
      });
    }
  }

  void _setPageIndicatorAnimation({bool isClockwiseAnimation = true}) {
    var multiplicator = isClockwiseAnimation ? 2 : -2;

    setState(() {
      _pageIndicatorAnimation = Tween(
        begin: 0.0,
        end: multiplicator * pi,
      ).animate(CurvedAnimation(parent: _pageIndicatorAnimationController, curve: Curves.easeIn));
      _pageIndicatorAnimationController.reset();
    });
  }
}
