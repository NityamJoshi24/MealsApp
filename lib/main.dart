import 'package:demo/dummy_data.dart';
import 'package:demo/models/meal.dart';
import 'package:demo/screens/category_meal_screen.dart';
import 'package:demo/screens/category_screen.dart';
import 'package:demo/screens/filter_screen.dart';
import 'package:demo/screens/meal_detail_screen.dart';
import 'package:demo/screens/tabs_screen.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<Meal> availableMeals = DUMMY_MEALS;
  List<Meal> favouriteMeals = [];

  Map<String, bool> filters = {
    'gluten': false,
    'lactose': false,
    'vegan': false,
    'vegetarian': false,
  };

  void _setFilters(Map<String, bool> filterData) {
    setState(() {
      filters = filterData;

      availableMeals = DUMMY_MEALS.where((meal) {
        if (filters['gluten']! && !meal.isGlutenFree) {
          return false;
        }
        if (filters['lactose']! && !meal.isLactoseFree) {
          return false;
        }
        if (filters['vegan']! && !meal.isVegan) {
          return false;
        }
        if (filters['vegetarian']! && !meal.isVegetarian) {
          return false;
        }
        return true;
      }).toList();
    });
  }

  void _toggleFavourite(String mealId) {
    final existingIndex =
        favouriteMeals.indexWhere((meal) => meal.id == mealId);
    if (existingIndex >= 0) {
      setState(() {
        favouriteMeals.removeWhere((meal) => meal.id == mealId);
      });
    } else {
      setState(() {
        favouriteMeals.add(DUMMY_MEALS.firstWhere((meal) => meal.id == mealId));
      });
    }
  }

  bool _isFavourite(String id) {
    return favouriteMeals.any((meal) => meal.id == id);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MealsApp',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          hintColor: Colors.lightBlue,
        ),
        initialRoute: '/',
        routes: {
          '/': (ctx) => TabsScreen(favouriteMeals: favouriteMeals),
          CategoryMealScreen.routeName: (ctx) =>
              CategoryMealScreen(availableMeals),
          MealDetailScreen.routeName: (ctx) =>
              MealDetailScreen(_toggleFavourite, _isFavourite),
          FiltersScreen.routeName: (ctx) => FiltersScreen(
                filters,
                _setFilters,
              ),
        },
        onUnknownRoute: (settings) {
          return MaterialPageRoute(
            builder: (ctx) => const CategoryScreen(),
          );
        });
  }
}
