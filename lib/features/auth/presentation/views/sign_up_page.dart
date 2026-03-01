import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:swd_test_app/core/resources/app_colors.dart';
import 'package:swd_test_app/core/utils/gap.dart';
import 'package:swd_test_app/core/widgets/background.dart';
import 'package:swd_test_app/core/widgets/custom_button.dart';
import 'package:swd_test_app/core/widgets/otp_widget.dart';
import 'package:swd_test_app/features/auth/presentation/widgets/progress_indicator.dart';
import 'package:swd_test_app/features/dashboard/presentation/views/dashboard_page.dart';
import 'package:swd_test_app/features/dashboard/presentation/views/home_screen.dart';

import '../../../../core/widgets/custom_textfield_widget.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final PageController _pageController = PageController();
  int currentStep = 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Background(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    if (currentStep > 1) {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.arrow_back_ios_rounded,
                        color: AppColors.greyLight,
                      ),
                      Text(
                        'Back',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.greyLight,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                currentStep == 1
                    ? GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Text(
                    'Sign in instead',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.orange,
                      foreground: Paint()
                        ..shader = LinearGradient(
                          colors: [
                            AppColors.orange,
                            AppColors.yellow,
                          ],
                        ).createShader(
                          const Rect.fromLTWH(200, 200, 200, 100),
                        ),
                    ),
                  ),
                )
                    : SizedBox.shrink(),
              ],
            ),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.78,
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(), // Disable swipe
                onPageChanged: (index) {
                  setState(() {
                    currentStep = index + 1;
                  });
                },
                children: [
                  accountVerifyForm(),
                  verifyEmailForm()

                ],
              ),
            ),


            StepProgressIndicator(
              currentStep: currentStep,
              totalSteps: 2,
              stepLabels: [
                'Account information',
                'Email verification',
              ],
              inactiveColor: const Color(0xFF3A3A3A),
            ),
          ],
        ).animate().fade(duration: Duration(milliseconds: 1000)),
      ),
    );
  }

  Widget accountVerifyForm(){
    return  SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Gap(20),
          Text(
            'Create an account',
            style: TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.w300,
              color: AppColors.white,
            ),
          ),
          Gap(20),
          Row(
            children: [
              Flexible(
                child: CustomTextField(
                  label: 'First name',
                  hintText: 'First name',
                  padding: EdgeInsets.all(20),
                  keyboardType: TextInputType.text,
                  onChanged: (value) => print(value),
                ),
              ),
              Gap(10),
              Flexible(
                child: CustomTextField(
                  label: 'Last name',
                  hintText: 'Last name',
                  padding: EdgeInsets.all(20),
                  keyboardType: TextInputType.text,
                  onChanged: (value) => print(value),
                ),
              ),
            ],
          ),
          Gap(10),
          CustomTextField(
            label: 'Phone number',
            hintText: 'Enter phone number',
            padding: EdgeInsets.all(20),
            keyboardType: TextInputType.text,
            onChanged: (value) => print(value),
          ),
          Gap(15),
          CustomTextField(
            label: 'Email address',
            hintText: 'Enter Email address',
            padding: EdgeInsets.all(20),
            keyboardType: TextInputType.text,
            onChanged: (value) => print(value),
          ),
          Gap(15),
          CustomTextField(
            label: 'Create Password',
            hintText: 'Enter Password',
            padding: EdgeInsets.all(20),
            isPassword: true,
            keyboardType: TextInputType.text,
            onChanged: (value) => print(value),
          ),
          Gap(15),
          CustomTextField(
            label: 'Referral Code (Optional)',
            hintText: 'Enter Referral Code',
            padding: EdgeInsets.all(20),
            keyboardType: TextInputType.text,
            onChanged: (value) => print(value),
          ),
          Gap(25),
          CustomButton(
            text: 'Sign Up',
            onPressed: () {
              // ✅ Navigate to next page
              _pageController.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
          ),
          Gap(10),
        ],
      ),
    );
  }

  Widget verifyEmailForm(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(30),
        Text(
          'Verify your email',
          style: TextStyle(
            fontSize: 29,
            fontWeight: FontWeight.w300,
            color: AppColors.white,
          ),
        ),
        Gap(30),
        Text(
          'Please enter the OTP sent to ',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.greyLight,
          ),
        ),
        Gap(4),
        Text(
          'tolu.ab19@gmail.com',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
        Gap(30),
        OtpInputWidget(
          borderColor: Color(0xFF4A4A4A),
          fillColor: Color(0xFF1A1A1A),
          textColor: Colors.white,
          onCompleted: (otp) => print(otp),
        ),
        Gap(25),
        Spacer(),
        CustomButton(
          text: 'Verify',
          onPressed: () {
            print('Verification completed');
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => DashboardScreen()));
          },
        ),
        Gap(20),
      ],
    ).animate().fade(duration: Duration(milliseconds: 1000));
  }
}