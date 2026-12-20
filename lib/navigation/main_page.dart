import 'package:flutter/material.dart';
import 'package:flutter5_hm1/favorites/favorites_page.dart';
import 'package:flutter5_hm1/menu/menu_page.dart';
import 'package:flutter5_hm1/navigation/bottom_menu.dart';
import 'package:flutter5_hm1/news/ui/page/news_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    NewsPage(),
    const FavoritesPage(),
    const MenuPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomMenu(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}