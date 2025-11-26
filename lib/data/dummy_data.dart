import 'package:flutter/material.dart';
import 'package:meal_app/models/category.dart';
import 'package:meal_app/models/meal.dart';

const availableCategories = [
  Category(id: 'c1', title: 'Italian', color: Colors.purple),
  Category(id: 'c2', title: 'Western', color: Color.fromARGB(255, 33, 168, 45)),
  Category(id: 'c3', title: 'American', color: Color.fromARGB(255, 215, 157, 40)),
  Category(id: 'c4', title: 'Austrian', color: Color.fromARGB(255, 162, 218, 22)),
  Category(id: 'c5', title: 'Mediterranean', color: Color.fromARGB(255, 20, 206, 226)),
  Category(id: 'c6', title: 'Dessert', color: Color.fromARGB(255, 30, 10, 146)),
  Category(id: 'c7', title: 'Breakfast', color: Color.fromARGB(255, 217, 15, 75),),
  Category(id: 'c8', title: 'Indian', color: Color.fromARGB(255, 184, 12, 121)),
  Category(id: 'c9', title: 'French', color: Color.fromARGB(255, 117, 92, 23)),
  Category(id: 'c10', title: 'Healthy', color: Color.fromARGB(255, 56, 56, 216)),
];


const dummyMeals = [
  // Italian
  Meal(
    id: 'm1',
    categories: ['c1'], // Italian only
    title: 'Spaghetti with Tomato Sauce',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/2/20/Spaghetti_Bolognese_mit_Parmesan_oder_Grana_Padano.jpg/800px-Spaghetti_Bolognese_mit_Parmesan_oder_Grana_Padano.jpg',
    duration: 20,
    ingredients: [
      '4 Tomatoes',
      '1 Tablespoon of Olive Oil',
      '1 Onion',
      '250g Spaghetti',
      'Spices',
      'Cheese (optional)',
    ],
    steps: [
      'Cut the tomatoes and onion.',
      'Boil salted water.',
      'Cook spaghetti for 10-12 minutes.',
      'Sauté onion, add tomatoes and spices.',
      'Combine sauce with spaghetti.',
    ],
    isGlutenFree: false,
    isVegan: true,
    isVegetarian: true,
    isLactoseFree: true,
  ),

  // Western
  Meal(
    id: 'm2',
    categories: ['c2'],
    title: 'Toast Hawaii',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/07/11/21/51/toast-3532016_1280.jpg',
    duration: 10,
    ingredients: [
      'White Bread',
      'Ham',
      'Pineapple',
      'Cheese',
      'Butter',
    ],
    steps: [
      'Butter the bread.',
      'Add ham, pineapple, cheese.',
      'Bake for 10 minutes.',
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: false,
  ),

  // American
  Meal(
    id: 'm3',
    categories: ['c3'],
    title: 'Classic Hamburger',
    affordability: Affordability.pricey,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2014/10/23/18/05/burger-500054_1280.jpg',
    duration: 45,
    ingredients: [
      '300g Beef',
      'Tomato',
      'Cucumber',
      'Onion',
      'Ketchup',
      'Burger Buns',
    ],
    steps: [
      'Form patties.',
      'Fry patties.',
      'Toast buns.',
      'Assemble burger.',
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  // Austrian
  Meal(
    id: 'm4',
    categories: ['c4'],
    title: 'Wiener Schnitzel',
    affordability: Affordability.luxurious,
    complexity: Complexity.challenging,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/03/31/19/29/schnitzel-3279045_1280.jpg',
    duration: 60,
    ingredients: [
      '8 Veal Cutlets',
      '4 Eggs',
      'Bread Crumbs',
      'Flour',
      'Butter',
      'Vegetable Oil',
      'Salt',
      'Lemon',
    ],
    steps: [
      'Tenderize cutlets.',
      'Coat in flour, egg, breadcrumbs.',
      'Fry until golden.',
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: false,
  ),

  // Mediterranean + Healthy
  Meal(
    id: 'm5',
    categories: ['c5', 'c10'], // Mediterranean + Healthy
    title: 'Salad with Smoked Salmon',
    affordability: Affordability.luxurious,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2016/10/25/13/29/smoked-salmon-salad-1768890_1280.jpg',
    duration: 15,
    ingredients: [
      'Arugula',
      'Salmon',
      'Olive Oil',
      'Mustard',
      'Balsamic Vinegar',
    ],
    steps: [
      'Cut greens.',
      'Mix dressing.',
      'Add salmon.',
    ],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: true,
  ),

  // Dessert + Healthy
  Meal(
    id: 'm6',
    categories: ['c6', 'c10'], // Dessert + Healthy
    title: 'Delicious Orange Mousse',
    affordability: Affordability.affordable,
    complexity: Complexity.hard,
    imageUrl:
        'https://cdn.pixabay.com/photo/2017/05/01/05/18/pastry-2274750_1280.jpg',
    duration: 240,
    ingredients: [
      'Gelatine',
      'Orange Juice',
      'Sugar',
      'Yoghurt',
      'Cream',
    ],
    steps: [
      'Dissolve gelatine.',
      'Add juice and sugar.',
      'Mix yogurt.',
      'Cool and add cream.',
    ],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),

  // Breakfast
  Meal(
    id: 'm7',
    categories: ['c7'],
    title: 'Pancakes',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/07/10/21/23/pancake-3529653_1280.jpg',
    duration: 20,
    ingredients: [
      'Flour',
      'Baking Powder',
      'Milk',
      'Egg',
      'Butter',
    ],
    steps: [
      'Mix ingredients.',
      'Cook on pan.',
    ],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),

  // Indian
  Meal(
    id: 'm8',
    categories: ['c8'],
    title: 'Creamy Indian Chicken Curry',
    affordability: Affordability.pricey,
    complexity: Complexity.challenging,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/06/18/16/05/indian-food-3482749_1280.jpg',
    duration: 35,
    ingredients: [
      'Chicken',
      'Garlic',
      'Ginger',
      'Coconut Milk',
      'Curry Spices',
    ],
    steps: [
      'Cook chicken.',
      'Blend spices.',
      'Add coconut milk.',
    ],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  // French + Dessert
  Meal(
    id: 'm9',
    categories: ['c6', 'c9'], // Dessert + French
    title: 'Chocolate Souffle',
    affordability: Affordability.affordable,
    complexity: Complexity.hard,
    imageUrl:
        'https://cdn.pixabay.com/photo/2014/08/07/21/07/souffle-412785_1280.jpg',
    duration: 45,
    ingredients: [
      'Chocolate',
      'Butter',
      'Milk',
      'Eggs',
      'Sugar',
    ],
    steps: [
      'Prepare ramekins.',
      'Melt chocolate.',
      'Whisk eggs.',
      'Bake.',
    ],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),

  // Mediterranean + Healthy
  Meal(
    id: 'm10',
    categories: ['c5', 'c10'], // Mediterranean + Healthy
    title: 'Asparagus Salad with Cherry Tomatoes',
    affordability: Affordability.luxurious,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/04/09/18/26/asparagus-3304997_1280.jpg',
    duration: 30,
    ingredients: [
      'Asparagus',
      'Pine Nuts',
      'Cherry Tomatoes',
      'Salad',
    ],
    steps: [
      'Cook asparagus.',
      'Roast pine nuts.',
      'Mix everything.',
    ],
    isGlutenFree: true,
    isVegan: true,
    isVegetarian: true,
    isLactoseFree: true,
  ),
];
