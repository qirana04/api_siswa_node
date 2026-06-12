import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'view/splash_screen.dart';
import 'viewmodel/student_viewmodel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StudentViewModel()),
      ],
      child: MaterialApp(
        title: 'Glacier Siswa',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: const Color(0xFFFF6B9D),
          scaffoldBackgroundColor: const Color(0xFFFFF5F8),
          fontFamily: 'Inter',
          colorScheme: ColorScheme.light(
            primary: const Color(0xFFFF6B9D),
            secondary: const Color(0xFF7C69FF),
            surface: const Color(0xFFFFFFFF),
            background: const Color(0xFFFFF5F8),
            error: const Color(0xFFFF4D4D),
            onPrimary: Colors.white,
            onSecondary: Colors.white,
            onSurface: const Color(0xFF2D1B24),
            onBackground: const Color(0xFF2D1B24),
          ),
          useMaterial3: true,
        ),
        home: SplashScreen(),
      ),
    );
  }
}
