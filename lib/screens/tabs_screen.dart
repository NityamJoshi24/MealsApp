import 'package:demo/screens/category_screen.dart';
import 'package:demo/screens/favourite_screen.dart';
import 'package:demo/widgets/main_drawer.dart';
import 'package:flutter/material.dart';

import '../models/meal.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key, required this.favouriteMeals});
  final List<Meal> favouriteMeals;

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {

  late List<Map<String, Object>> _pages;
  int _selectedPagesIndex = 0;

  @override
  void initState() {
    _pages = [
      {
        'page': const CategoryScreen(),
        'title': 'Categories', 
      },
      {
        'page': FavouriteScreen(favouriteMeals: widget.favouriteMeals),
        'title': 'Favourites',
      }
    ];
    super.initState();
  }

  void _selectPage(int index) {
    setState(() {
      _selectedPagesIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_pages[_selectedPagesIndex]['title'].toString()),
      ),
      drawer: MainDrawer(),
      body: _pages[_selectedPagesIndex]['page'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectedPagesIndex, 
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories', 
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Favourites', 
          ),
        ],
      ),
    );
  }
}
