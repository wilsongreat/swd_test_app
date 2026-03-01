import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:swd_test_app/core/resources/app_colors.dart';
import 'package:swd_test_app/core/resources/assets/icons.dart';
import 'package:swd_test_app/core/utils/gap.dart';
import 'package:swd_test_app/core/utils/screen_utils.dart';
import 'package:swd_test_app/features/dashboard/presentation/widgets/more_actions.dart';
import 'package:swd_test_app/features/dashboard/presentation/widgets/news_update_section.dart';
import 'package:swd_test_app/features/dashboard/presentation/widgets/quick_actions.dart';
import 'package:swd_test_app/features/dashboard/presentation/widgets/wallet_card.dart';
import 'package:swd_test_app/resources/resources.dart';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<NewsItem> newsItems = [
    NewsItem(
      imageUrl: 'https://picsum.photos/400/250?random=1',
      title: 'Special Offer This Week',
      description: 'Get up to 50% cashback on all transactions',
      onTap: () => print('News 1 tapped'),
    ),
    NewsItem(
      imageUrl: 'https://picsum.photos/400/250?random=2',
      title: 'New Feature Update',
      description: 'Check out our latest features',
      onTap: () => print('News 2 tapped'),
    ),
    NewsItem(
      imageUrl: 'https://picsum.photos/400/250?random=3',
      title: 'Security Update',
      description: 'We have improved our security',
      onTap: () => print('News 3 tapped'),
    ),
    NewsItem(
      imageUrl: 'https://picsum.photos/400/250?random=4',
      title: 'Partnership Announcement',
      description: 'We partnered with leading brands',
      onTap: () => print('News 4 tapped'),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: fullHeight(context)  * .4,
              width: fullWidth(context),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(30), bottomLeft: Radius.circular(30))
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height:50,
                          width:50,
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.black)
                          ),
                          child: SvgPicture.asset(Svgs.user01),
                        ),
                        Text('Welcome, Sam 👋🏾',style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300),),
                        Container(
                          height:50,
                          width:50,
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.black)
                          ),
                          child: SvgPicture.asset(Svgs.notification),
                        ),

                      ],
                    ),
                    Gap(20),
                    WalletBalanceCard(
                      balance: 'NGN 50,000',
                      cashback: 'N341.20',
                      accNo: '8192017482',
                      depositFee: 'N20',
                      onCopyMoniePoint: () {
                        print('Moniepoint copied');
                      },
                    ).animate().fade(duration: Duration(milliseconds: 800)).slideY(curve: Curves.easeIn),

                    Gap(20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        QuickActionItem(
                          icon: Svgs.plus,
                          label: 'Top up',
                        ),
                        CustomVerticalDivider(),
                        QuickActionItem(
                          icon: Svgs.send,
                          label: 'Transfer',),
                        CustomVerticalDivider(),
                        QuickActionItem(
                          icon: Svgs.clock21,
                          label: 'History',
                        ),
                      ],
                    ),
                    Gap(20),

                  ],),
                ),
              ),
            ),
            Gap(20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  MoreActionsSection(
                    title: 'Quick Actions',
                    actions: [
                      ActionItem(
                        icon: Svgs.icBaselineDataSaverOff,
                        label: 'Data',
                        onTap: () => print('Data tapped'),
                      ),
                      ActionItem(
                        icon: Svgs.biCreditCard2Front,
                        label: 'Airtime',
                        onTap: () => print('Airtime tapped'),
                      ),
                      ActionItem(
                        icon: Svgs.showmax,
                        label: 'Showmax',
                        onTap: () => print('Showmax tapped'),
                      ),
                      ActionItem(
                        icon: Svgs.creditCard01,
                        label: 'Giftcards',
                        onTap: () => print('Giftcards tapped'),
                      ),
                      ActionItem(
                        icon: Svgs.casinoChips1,
                        label: 'Betting',
                        onTap: () => print('Betting tapped'),
                      ),
                      ActionItem(
                        icon: Svgs.materialSymbolsSettingsBackupRestoreSharp,
                        label: 'Electricity',
                        onTap: () => print('Electricity tapped'),
                      ),
                      ActionItem(
                        icon: Svgs.materialSymbolsSubscriptionsOutlineRounded,
                        label: 'TV/Cable',
                        onTap: () => print('TV/Cable tapped'),
                      ),
                      ActionItem(
                        icon: Svgs.materialSymbolsPasswordRounded,
                        label: 'E-Pin',
                        onTap: () => print('E-Pin tapped'),
                      ),
                    ],
                  ).animate().fade(duration: Duration(milliseconds: 800)).slideX(curve: Curves.easeIn),
                  Gap(20),
                  NewsUpdateSection(
                    newsItems: newsItems,
                    onViewAll: () {})
                ],
              ),
            )

          ],
        ).animate().fade(duration: Duration(milliseconds: 500)),
      ),
    );
  }



}

