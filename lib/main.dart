import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'pages/portfolio_page.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio Student',
      theme: ThemeData(
        useMaterial3: false,
        scaffoldBackgroundColor: AppColors.greyBg,
        primaryColor: AppColors.orange,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.orange, primary: AppColors.orange),
      ),
      home: const RootShell(),
    );
  }
}
