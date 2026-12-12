import 'package:flutter/material.dart';
import "package:flutter_screenutil/flutter_screenutil.dart";
import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';
import 'constants.dart';

void main() => runApp(const AgbayaniFacebook());

class AgbayaniFacebook extends StatelessWidget {
  const AgbayaniFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Facebook Replication',
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: FB_BACKGROUND,
            colorScheme: ColorScheme.fromSeed(
              seedColor: FB_PRIMARY,
              primary: FB_PRIMARY,
              secondary: FB_SECONDARY,
              surface: FB_SURFACE,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: FB_SURFACE,
              foregroundColor: FB_TEXT,
              surfaceTintColor: Colors.transparent,
            ),
            cardTheme: const CardThemeData(
              color: FB_SURFACE,
              surfaceTintColor: Colors.transparent,
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: FB_SURFACE,
              selectedItemColor: FB_DARK_PRIMARY,
              unselectedItemColor: FB_TEXT,
            ),
          ),
          initialRoute: '/home',
          routes: {
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
