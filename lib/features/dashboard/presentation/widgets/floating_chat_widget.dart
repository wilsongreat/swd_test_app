import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:swd_test_app/core/resources/app_colors.dart';
import 'package:swd_test_app/resources/resources.dart';

class FloatingChatButton extends StatelessWidget {
  final VoidCallback onPressed;
  final double size;

  const FloatingChatButton({
    Key? key,
    required this.onPressed,
    this.size = 70,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.orange, // Coral red
              AppColors.orange, // Coral re
              AppColors.yellow, // Peachy orange
            ],
            stops: [0.0, 0.5,1.0],
          ),

        ),
        child: SvgPicture.asset(Svgs.chatConversationCircle,)
      ),
    );
  }
}