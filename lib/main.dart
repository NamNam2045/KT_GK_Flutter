import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/intro_screen.dart';
import 'viewmodels/article_view_model.dart';
import 'viewmodels/favorites_view_model.dart';

void main() {
  runApp(NewsAppMidterm());
}

class NewsAppMidterm extends StatelessWidget {
  const NewsAppMidterm({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ArticleViewModel()),
        ChangeNotifierProvider(create: (_) => FavoritesViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'News App Midterm',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          scaffoldBackgroundColor: Color(0xFFF6F8FC),
          appBarTheme: AppBarTheme(centerTitle: true),
          cardTheme: CardThemeData(
            elevation: 1.5,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
        home: IntroScreen(),
      ),
    );
  }
}
