import 'package:flutter/material.dart';
import 'package:islami/core/cache_helper.dart';
import 'package:islami/models/splash_screen.dart';
import 'package:islami/screens/home/home_screen.dart';
import 'package:islami/screens/sura_details/sura_details_screen.dart';
import 'package:islami/screens/hadeth_details/hadeth_details_screen.dart';

import 'package:islami/screens/azkar_details/azkar_details_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Islami',
      theme: ThemeData(useMaterial3: true),
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (context) => const SplashScreen(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        SuraDetailsScreen.routeName: (context) => const SuraDetailsScreen(),
        HadethDetailsScreen.routeName: (context) => const HadethDetailsScreen(),
        AzkarDetailsScreen.routeName: (context) => const AzkarDetailsScreen(),
      },
    );
  }
}
