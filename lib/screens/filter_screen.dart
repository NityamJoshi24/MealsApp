import 'package:demo/widgets/main_drawer.dart';
import 'package:flutter/material.dart';

class FiltersScreen extends StatefulWidget {
  static const routeName = '/filters';

  final Function saveFilters;
  final Map<String, bool> currentFilters;

  const FiltersScreen(this.currentFilters, this.saveFilters, {super.key});

  @override
  _FilterScreenState createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FiltersScreen> {
  bool glutenFree = false;
  bool lactoseFree = false;
  bool vegan = false;
  bool vegetarian = false;

  @override
  void initState() {
    glutenFree = widget.currentFilters['gluten']!;
    lactoseFree = widget.currentFilters['lactose']!;
    vegan = widget.currentFilters['vegan']!;
    vegetarian = widget.currentFilters['vegetarian']!;
    super.initState();
  }

  SwitchListTile buildListSwitchTile(
    String title,
    bool currentValue,
    ValueChanged<bool> updateValue,
  ) {
    return SwitchListTile(
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 20,
          ),
        ),
        value: currentValue,
        onChanged: updateValue);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Filters'),
      ),
      drawer: MainDrawer(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            child: Text(
              'Adjust your meal selection',
              style: TextStyle(
                  fontSize: 30,
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                buildListSwitchTile('Gluten-Free', glutenFree, (newValue) {
                  setState(() {
                    glutenFree = newValue;
                  });
                }),
                buildListSwitchTile('Lactose-Free', lactoseFree, (newValue) {
                  setState(() {
                    lactoseFree = newValue;
                  });
                }),
                buildListSwitchTile('Vegan', vegan, (newValue) {
                  setState(() {
                    vegan = newValue;
                  });
                }),
                buildListSwitchTile('Vegetarian', vegetarian, (newValue) {
                  setState(() {
                    vegetarian = newValue;
                  });
                }),
                Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(20),
                  child: ElevatedButton(
                    onPressed: () {
                      final selectedFilters = {
                        'gluten': glutenFree,
                        'lactose': lactoseFree,
                        'vegan': vegan,
                        'vegetarian': vegetarian,
                      };
                      widget.saveFilters(selectedFilters);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlue,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Save Filters'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
