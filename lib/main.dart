import 'package:article_app/view/article_screen.dart';
import 'package:article_app/view/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            textTheme: GoogleFonts.interTextTheme(
              TextTheme(
                displayLarge:   TextStyle(fontSize: 57.sp, fontWeight: FontWeight.w400),
                displayMedium:  TextStyle(fontSize: 45.sp, fontWeight: FontWeight.w400),
                displaySmall:   TextStyle(fontSize: 36.sp, fontWeight: FontWeight.w400),
                headlineLarge:  TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w700),
                headlineMedium: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.w700),
                headlineSmall:  TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
                titleLarge:     TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w600),
                titleMedium:    TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
                titleSmall:     TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                bodyLarge:      TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400),
                bodyMedium:     TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                bodySmall:      TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400),
                labelLarge:     TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                labelMedium:    TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
                labelSmall:     TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w400,color: Color(0xff595959)),
              ),
            ),
          ),
          home: NewsHomePage(),
        );
      },
    );
  }
}