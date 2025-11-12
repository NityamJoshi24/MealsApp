import 'dart:typed_data';

import 'package:demo/dummy_data.dart';
import 'package:flutter/material.dart';

class MealDetailScreen extends StatelessWidget {
  static const routeName = '/meal-detail';

  final Function toggleFavorite;
  final Function isFavorite;

  const MealDetailScreen(this.toggleFavorite, this.isFavorite, {super.key});

  Widget buildContainer(Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      height: 200,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final mealId = ModalRoute.of(context)!.settings.arguments as String;
    final selectedMeal = DUMMY_MEALS.firstWhere((meal) => meal.id == mealId);
    return Scaffold(
        appBar: AppBar(
          title: Text(selectedMeal.title),
        ),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              child: Image.network(
                selectedMeal.imageUrl,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Text(
              'Ingredients',
              style: TextStyle(
                fontSize: 25,
                color: Theme.of(context).primaryColor,
              ),
            ),
            buildContainer(
              ListView.builder(
                itemBuilder: (context, index) => Card(
                  color: Theme.of(context).hintColor,
                  child: Container(
                      padding: const EdgeInsets.all(5),
                      margin: const EdgeInsets.all(5),
                      child: Text(
                        selectedMeal.ingredients[index],
                        style: const TextStyle(
                          fontSize: 20,
                        ),
                      )),
                ),
                itemCount: selectedMeal.ingredients.length,
              ),
            ),
            Text(
              'Steps',
              style: TextStyle(
                fontSize: 25,
                color: Theme.of(context).primaryColor,
              ),
            ),
            buildContainer(
              ListView.builder(
                itemBuilder: (context, index) => Card(
                  color: Theme.of(context).hintColor,
                  child: Container(
                      padding: const EdgeInsets.all(5),
                      margin: const EdgeInsets.all(5),
                      child: Text(
                        selectedMeal.steps[index],
                        style: const TextStyle(
                          fontSize: 20,
                        ),
                      )),
                ),
                itemCount: selectedMeal.steps.length,
              ),
            ),
            FloatingActionButton(
              onPressed: () => {
                toggleFavorite(mealId),
              },
              child: Icon(isFavorite(mealId) ? Icons.star : Icons.star_border),
            )
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endTop);
  }
}
