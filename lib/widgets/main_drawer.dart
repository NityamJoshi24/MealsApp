import 'package:demo/screens/filter_screen.dart';
import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  Widget buildListTile(String title, IconData icon, VoidCallback tapHandler) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.blue,
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.lightBlue,
        ),
      ),
      onTap: tapHandler,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: Theme.of(context).hintColor,
            padding: const EdgeInsets.only(top: 80, left: 35),
            child: Text(
              'Cooking Up!',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 20, left: 20),
            child: Column(
              children: [
                buildListTile('Meals', Icons.restaurant, () {
                  Navigator.of(context).pushReplacementNamed('/');
                }),
                buildListTile('Filters', Icons.settings, () {
                  Navigator.of(context)
                      .pushReplacementNamed(FiltersScreen.routeName);
                }),
              ],
            ),
          )
        ],
      ),
    );
  }
}
