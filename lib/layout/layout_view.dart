import 'package:flutter/material.dart';
import 'package:islami_app_c17_sun_4pm/Radio/radio_view.dart';
import 'package:islami_app_c17_sun_4pm/Time/time_view.dart';
import 'package:islami_app_c17_sun_4pm/core/gen/assets.gen.dart';
import 'package:islami_app_c17_sun_4pm/hadith/hadith_view.dart';
import 'package:islami_app_c17_sun_4pm/quran/quran_view.dart';
import 'package:islami_app_c17_sun_4pm/sebha/sebha_view.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int selectedBottomBarIndex = 0;
  List<Widget> screens = [
    QuranView(),
    HadithView(),
    SebhaView(),
    RadioView(),
    TimeView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedBottomBarIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedBottomBarIndex,
        onTap: (index) {
          print(index);
          selectedBottomBarIndex = index;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Assets.icons.quranInActiveIcn.svg(width: 25, height: 25),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.quranActiveIcn.svg(width: 22, height: 22),
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.hadithInActiveIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.hadithActiveIcn.svg(width: 22, height: 22),
            ),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.sebhaInActiveIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.sebahaActiveIcn.svg(width: 22, height: 22),
            ),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.radioInActiveIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.radioActiveIcn.svg(width: 22, height: 22),
            ),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.timeInActiveIcn.svg(width: 22, height: 22),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.timeActiveIcn.svg(width: 22, height: 22),
            ),
            label: "Time",
          ),
        ],
      ),
    );
  }
}
