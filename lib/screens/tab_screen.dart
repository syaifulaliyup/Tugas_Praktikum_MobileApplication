import 'package:flutter/material.dart';
import 'package:meal_app/models/meal.dart';
import 'package:meal_app/screens/categories.dart';
import 'package:meal_app/screens/meals.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 0;
 
  final List<Meal> _favoriteMeals = [];

  
  void _toggleFavoriteStatus(Meal meal) {
    
    final isExisting = _favoriteMeals.contains(meal);

    setState(() {
      if (isExisting) {
        
        _favoriteMeals.remove(meal);
        _showSnakeBar('Meal is no longer a favorite.');
      } else {
        
        _favoriteMeals.add(meal);
        _showSnakeBar('Marked as a favorite!');
      }
    });
  }

  
  void _showSnakeBar(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

 
  bool _isMealFavorite(Meal meal) {
    return _favoriteMeals.contains(meal);
  }

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    
    Widget activePage = CategoriesScreen(
      onToggleFavorite: _toggleFavoriteStatus,
      isMealFavorite: _isMealFavorite,
    );
    var activePageTitle = 'Pick Your Category';

    if (_selectedPageIndex == 1) {
      
      activePage = MealsScreen(
        title: 'Your Favorites Meals',
        meals: _favoriteMeals,
        onToggleFavorite: _toggleFavoriteStatus,
        isMealFavorite: _isMealFavorite,
      );
      activePageTitle = 'Favorites';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectedPageIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}