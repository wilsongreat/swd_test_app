import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:swd_test_app/core/resources/app_colors.dart';
import 'package:swd_test_app/core/utils/gap.dart';
import 'package:swd_test_app/core/widgets/background.dart';
import 'package:swd_test_app/core/widgets/custom_button.dart';
import 'package:swd_test_app/core/widgets/custom_textfield_widget.dart';
import 'package:swd_test_app/features/auth/presentation/views/sign_up_page.dart';
import 'package:swd_test_app/features/dashboard/presentation/views/dashboard_page.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  Widget build(BuildContext context) {
    return Background(child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Gap(30),
        Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
              color: Color(0XFF1E1E1E),
              borderRadius: BorderRadius.circular(10)
          ),
        ),
        Gap(20),
        Text('Welcome back 👋🏾', style: TextStyle(fontSize: 35,color: AppColors.white),),
        Gap(70),
        CustomTextField(
          label: 'Username',
          hintText: 'Enter username',
          padding: EdgeInsets.all(20),
          keyboardType: TextInputType.text,
          onChanged: (value) => print(value),
        ),
        Gap(25),
        CustomTextField(
          label: 'Password',
          hintText: 'Enter Password',
          padding: EdgeInsets.all(20),
          isPassword: true,
          keyboardType: TextInputType.text,
          onChanged: (value) => print(value),
        ),
        Gap(10),

        Align(alignment: Alignment.topLeft,
            child: Text('Forgot password?', style: TextStyle(fontSize: 14,color: AppColors.greyLight,fontWeight: FontWeight.w400),)),

        Gap(20),
        CustomButton(text: 'Sign in', onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => DashboardScreen()));

        }),
        Gap(20),
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade400,
            ),
            children: [
              TextSpan(
                text: "I don't have an account, ",
              ),
              TextSpan(
                text: 'Create account',
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => SignUpPage()));
                  },
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  foreground: Paint()
                    ..shader = LinearGradient(
                      colors: [
                        AppColors.orange,
                        AppColors.yellow,
                      ],
                    ).createShader(
                      Rect.fromLTWH(200, 200, 200, 100),
                    ),
                ),
              ),
            ],
          ),
        )
      ],
    ).animate().fade(duration: Duration(milliseconds: 1000)),);
  }
}