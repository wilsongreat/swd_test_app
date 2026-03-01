import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:swd_test_app/core/config/di_container.dart';
import 'package:swd_test_app/core/config/di_container.dart' as dicontainer;
import 'package:swd_test_app/features/auth/presentation/controller/auth_controller.dart';
import 'package:swd_test_app/features/auth/presentation/views/sign_in_page.dart';

void main()async {
  await dicontainer.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => diContainer<AuthController>()),

      ],
      child: ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          builder: (BuildContext context, _) {
            return GestureDetector(
              onTap: () {
                FocusScopeNode currentFocus = FocusScope.of(context);
                if (!currentFocus.hasPrimaryFocus &&
                    currentFocus.focusedChild != null) {
                  currentFocus.focusedChild!.unfocus();
                }
              },
              child: MaterialApp(
                title: 'Flutter Demo',
                debugShowCheckedModeBanner: false,
                theme: ThemeData(
                    colorScheme: .fromSeed(seedColor: Colors.deepPurple),
              ),
              home: const SignInPage(),
            ));
          }),
    );
  }
}


