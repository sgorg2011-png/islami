import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/cache_helper.dart';
import 'package:islami/core/sura_data.dart';
import 'package:islami/models/sura_model.dart';
import 'package:islami/screens/home/tabs/hadeth_tab.dart';
import 'package:islami/screens/home/tabs/quran_tab.dart';
import 'package:islami/screens/home/tabs/radio_tab.dart';
import 'package:islami/screens/home/tabs/sebha_tab.dart';
import 'package:islami/screens/home/tabs/time_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<SuraModel> recentSuras = [];

  @override
  void initState() {
    super.initState();
    loadRecentSuras();
  }

  void loadRecentSuras() {
    List<String>? recentIds = CacheHelper.getStringList(key: 'recent_suras');
    if (recentIds != null) {
      recentSuras = recentIds.map((id) {
        int index = int.parse(id);
        return SuraData.suraList[index - 1];
      }).toList();
    } else {
      recentSuras = [];
    }
  }

  void saveLastSura(int index) async {
    List<String> lastSuras =
        CacheHelper.getStringList(key: 'recent_suras') ?? [];
    lastSuras.remove(index.toString());

    lastSuras.insert(0, index.toString());

    if (lastSuras.length > 5) {
      lastSuras = lastSuras.sublist(0, 5);
    }

    await CacheHelper.saveData(key: 'recent_suras', value: lastSuras);
    setState(() {
      loadRecentSuras();
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> tabs = [
      QuranTab(
        recentSuras: recentSuras,
        onRefresh: () {
          setState(() {
            loadRecentSuras();
          });
        },
        onSuraSaved: (index) {
          saveLastSura(index);
        },
      ),
      const HadethTab(),
      const SebhaTab(),
      const RadioTab(),
      const TimeTab(),
    ];

    return Stack(
      children: [
        Opacity(
          opacity: 0.4,
          child: Image.asset(
            selectedIndex == 1
                ? AppAssets.hadethBackground
                : selectedIndex == 2
                ? AppAssets.sebhaBackground
                : selectedIndex == 3
                ? AppAssets.radioBackground
                : selectedIndex == 4
                ? AppAssets.timeBackground
                : AppAssets.background,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(child: tabs[selectedIndex]),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.primaryColor,
            currentIndex: selectedIndex,
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            showUnselectedLabels: false,
            showSelectedLabels: true,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.black,
            items: [
              BottomNavigationBarItem(
                icon: _buildNavIcon(AppAssets.quranIcon, 0, isSvg: false),
                label: "Quran",
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(AppAssets.hadethIcon, 1, isSvg: true),
                label: "Hadeth",
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(AppAssets.sebhaIcon, 2, isSvg: true),
                label: "Sebha",
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(AppAssets.radioIcon, 3, isSvg: true),
                label: "Radio",
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(AppAssets.timeIcon, 4, isSvg: true),
                label: "Time",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNavIcon(String path, int index, {required bool isSvg}) {
    bool isSelected = selectedIndex == index;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black.withOpacity(0.6) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: isSvg
          ? SvgPicture.asset(
              path,
              colorFilter: ColorFilter.mode(
                isSelected ? Colors.white : Colors.black,
                BlendMode.srcIn,
              ),
              width: 24,
              height: 24,
            )
          : Image.asset(
              path,
              color: isSelected ? Colors.white : Colors.black,
              width: 24,
              height: 24,
            ),
    );
  }
}
