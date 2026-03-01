import 'package:flutter/material.dart';
import 'package:swd_test_app/core/resources/app_colors.dart';
import 'package:swd_test_app/core/resources/assets/icons.dart';
import 'package:swd_test_app/core/widgets/dashboard_view.dart';
import 'package:swd_test_app/features/dashboard/data/models/dashboard_model.dart';
import 'package:swd_test_app/features/dashboard/presentation/views/home_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key, this.selectedIndex = 0}) : super(key: key);

  final int selectedIndex;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
  }

  late final int _selectedIndex = widget.selectedIndex;
  List<DashboardModel> navigationBarItems = [
    DashboardModel(label: 'Home', icon: AppIcons.houseSvg),
    DashboardModel(label: 'Services', icon: AppIcons.moreSvg),
    DashboardModel(label: 'Statistics', icon: AppIcons.arrowDownSvg),
    DashboardModel(label: 'Referrals', icon: AppIcons.profileSvg),
    DashboardModel(label: 'Settings', icon: AppIcons.settingsSvg),
  ];

  final List<Widget> screens = <Widget>[
    const HomeScreen(),
     Container(
       color: AppColors.black,
     ),
     Container(
       color: AppColors.black,
     ),
     Container(
       color: AppColors.black,
     ),
     Container(
       color: AppColors.black,
     ),


  ];

  @override
  Widget build(BuildContext context) {
    return DashboardView(
      selectedIndex: _selectedIndex,
      screens: screens,
      navigationBarItems: navigationBarItems,
    );
  }
}
