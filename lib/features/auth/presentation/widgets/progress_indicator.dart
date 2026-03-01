import 'package:flutter/material.dart';
import 'package:swd_test_app/core/resources/app_colors.dart';

class StepProgressIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final List<String> stepLabels;
  final Color activeColor;
  final Color inactiveColor;

  const StepProgressIndicator({
    Key? key,
    required this.currentStep,
    required this.totalSteps,
    required this.stepLabels,
    this.activeColor = AppColors.white,
    this.inactiveColor = const Color(0xFF3A3A3A),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Progress bars
        Row(
          children: List.generate(
            totalSteps,
                (index) => Expanded(
              child: Container(
                height: 3,
                margin: EdgeInsets.symmetric(horizontal: index == 0 ? 0 : 2),
                decoration: BoxDecoration(
                  color: index < currentStep ? activeColor : inactiveColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          stepLabels[currentStep - 1],
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.grey.shade400,
          ),
        ),
      ],
    );
  }
}