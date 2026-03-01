import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:swd_test_app/core/resources/app_colors.dart';
import 'package:swd_test_app/features/dashboard/presentation/widgets/floating_chat_widget.dart';


import '../../features/dashboard/data/models/dashboard_model.dart';


class DashboardView extends StatefulWidget {
  const DashboardView({
    Key? key,
    this.selectedIndex = 0,
    required this.screens,
    required this.navigationBarItems,
  }) : super(key: key);

  final int selectedIndex;
  final List<Widget> screens;
  final List<DashboardModel> navigationBarItems;

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  late int _selectedIndex = widget.selectedIndex;
  late List<DashboardModel> navigationBarItems;
  late List<Widget> screens;

  @override
  void initState() {
    super.initState();
    navigationBarItems = widget.navigationBarItems;
    screens = widget.screens;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.black,
        selectedFontSize: 10.sp,
        unselectedFontSize: 10.sp,
        selectedItemColor: AppColors.white,
        unselectedItemColor: AppColors.darkGrey,
        items: List.generate(
          navigationBarItems.length,
          (index) {
            final item = navigationBarItems[index];
            return _navigationBarItem(
              icon: item.icon,
              label: item.label,
            );
          },
        ),
      ),
      floatingActionButton: FloatingChatButton(
        onPressed: () {
          print('Chat button pressed');
        },
      ).animate().fade(duration: Duration(milliseconds: 2000)).then().shakeY(duration: Duration(milliseconds: 3000)),
    );
  }

  BottomNavigationBarItem _navigationBarItem({
    required String icon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: EdgeInsets.symmetric(vertical: 10 * 0.5),
        child: SvgPicture.asset(
          icon,
          colorFilter: const ColorFilter.mode(
            AppColors.darkGrey,
            BlendMode.srcIn,
          ),
        ),
      ),
      activeIcon: Padding(
        padding: EdgeInsets.symmetric(vertical:10 * 0.5),
        child: SvgPicture.asset(
          icon,
          colorFilter: const ColorFilter.mode(
            AppColors.white,
            BlendMode.srcIn,
          ),
        ),
      ),
      label: label,
    );
  }
}
