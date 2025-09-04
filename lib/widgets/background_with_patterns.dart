import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BackgroundWithPatterns extends StatelessWidget {
  const BackgroundWithPatterns({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background-mobile.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: SvgPicture.asset(
              'assets/images/pattern-squiggly-line-top.svg',
              height: 120,
              colorFilter: ColorFilter.mode(
                Colors.white.withOpacity(0.08),
                BlendMode.srcIn,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: SvgPicture.asset(
              'assets/images/pattern-squiggly-line-bottom-mobile-tablet.svg',
              height: 150,
              colorFilter: ColorFilter.mode(
                const Color(0xFFFF6B6B).withOpacity(0.2),
                BlendMode.srcIn,
              ),
            ),
          ),
          Positioned(
            top: 250,
            right: -30,
            child: SvgPicture.asset(
              'assets/images/pattern-circle.svg',
              height: 100,
              colorFilter: ColorFilter.mode(
                Colors.white.withOpacity(0.03),
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
