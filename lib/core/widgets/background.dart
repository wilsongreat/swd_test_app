import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:swd_test_app/core/resources/app_colors.dart';

class Background extends StatelessWidget {
  final Widget child;
  final AppBar? appBar;
  const Background({super.key, required this.child, this.appBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body:  Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.black,
        child: Stack(
          children: [
            Positioned(
              top: -250.h,
              right: -250.w,
              child: Container(
                width: 600.w,
                height: 500.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors:  [
                     // AppColors.greyLight.withValues(alpha: 0.25),
                      Color(0xFFFFAF65).withValues(alpha: 0.20),
                      Color(0xFFFFAF65).withValues(alpha: 0.1),
                      Colors.transparent,
                    ],
                    stops: [0.0, 0.6, 1.0],
                  ),
                ),
              ),
            ),

            SafeArea(
              child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: child
              ),
            ),
          ],
        ),
      ),
    );
  }
}
