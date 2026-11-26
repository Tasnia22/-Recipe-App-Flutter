
import 'package:flutter/material.dart';
import 'recipe.dart';
import 'recipe_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: RecipePage(),
    );
  }
}

class RecipePage extends StatelessWidget {
  RecipePage({super.key});

  final List<Recipe> recipes = getRecipes();

  final List<Color> colors = [
    const Color(0xFFFFD9C2),
    const Color(0xFFB7EBD8),
    const Color(0xFFDCCBFF),
    const Color(0xFFB7EBD8),
    const Color(0xFFFFD9C2),
    const Color(0xFFD9F7B8),
    const Color(0xFFC8D5FF),
  ];

  final List<IconData> foodIcons = [
    Icons.dinner_dining,
    Icons.eco,
    Icons.local_drink,
    Icons.restaurant,
    Icons.set_meal,
    Icons.ramen_dining,
    Icons.icecream,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FF),

      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: const Color(0xFF6546C7),
        foregroundColor: Colors.white,
        title: const Text(
          'Food Recipes',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: const Icon(
          Icons.restaurant_menu,
          size: 30,
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 18),
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
              ),
            ),
            child: Text(
              '${recipes.length.toString().padLeft(2, '0')} ITEMS',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),

        itemCount: recipes.length,

        itemBuilder: (context, index) {
          final recipe = recipes[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withOpacity(0.07),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),

            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),

              leading: Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: colors[index],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  foodIcons[index],
                  color: const Color(0xFF49368D),
                  size: 27,
                ),
              ),

              title: Text(
                recipe.title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF211747),
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 7),
                child: Text(
                  recipe.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF625B7D),
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              trailing: const Icon(
                Icons.chevron_right,
                color: Color(0xFF75649D),
                size: 28,
              ),
            ),
          );
        },
      ),
    );
  }
}
