import 'package:flutter/material.dart';

class TodaysMealsPage extends StatefulWidget {
  const TodaysMealsPage({super.key});

  @override
  State<TodaysMealsPage> createState() => _TodaysMealsPageState();
}

/// ---------------- MODELS ----------------

class MealItem {
  String id;
  String name;
  int calories;

  MealItem({required this.id, required this.name, required this.calories});
}

class Meal {
  String id;
  String name;
  String icon;
  List<MealItem> items;
  bool isOpen;

  Meal({
    required this.id,
    required this.name,
    required this.icon,
    this.items = const [],
    this.isOpen = false,
  });

  int get totalCalories => items.fold(0, (sum, item) => sum + item.calories);
}

/// ---------------- PAGE ----------------

class _TodaysMealsPageState extends State<TodaysMealsPage> {
  int goalCalories = 2000;

  /// ---------------- DUMMY DATA ----------------
  List<Meal> meals = [
    Meal(
      id: "1",
      name: "Breakfast",
      icon: "breakfast",
      items: [
        MealItem(id: "1", name: "Omelette", calories: 250),
        MealItem(id: "2", name: "Toast", calories: 150),
      ],
    ),
    Meal(
      id: "2",
      name: "Lunch",
      icon: "lunch",
      items: [
        MealItem(id: "3", name: "Rice & Chicken", calories: 500),
      ],
    ),
  ];

  Map<String, IconData> iconMap = {
    "breakfast": Icons.free_breakfast,
    "lunch": Icons.lunch_dining,
    "dinner": Icons.dinner_dining,
    "snack": Icons.cookie,
  };

  int get totalCalories =>
      meals.fold(0, (sum, meal) => sum + meal.totalCalories);

  /// ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7FDF7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Today's Meals",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _goalSection(),
            const SizedBox(height: 25),
            for (var meal in meals)
              _mealTile(
                meal: meal,
                onTap: () => setState(() => meal.isOpen = !meal.isOpen),
                onAddItem: () => _addFoodItem(context, meal),
                onEditItem: (i) => _editFoodItem(context, meal, i),
                onDeleteItem: (i) => setState(() => meal.items.removeAt(i)),
                onDeleteMeal: () => setState(() => meals.remove(meal)),
              ),
            const SizedBox(height: 60),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
        onPressed: () => _addNewMeal(context),
      ),
    );
  }

  /// ---------------- GOAL SECTION ----------------

  Widget _goalSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Today's Goal",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Row(
              children: [
                Text(
                  "$totalCalories / $goalCalories kcal",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, size: 18),
                  onPressed: () => _editGoalCalories(context),
                )
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: totalCalories / goalCalories,
          minHeight: 10,
          backgroundColor: Colors.grey.shade300,
          valueColor: AlwaysStoppedAnimation(
            totalCalories > goalCalories ? Colors.red : Colors.green,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "${goalCalories - totalCalories} kcal remaining",
          style: TextStyle(
            color: totalCalories > goalCalories ? Colors.red : Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  /// ---------------- MEAL TILE ----------------

  Widget _mealTile({
    required Meal meal,
    required VoidCallback onTap,
    required VoidCallback onAddItem,
    required Function(int) onEditItem,
    required Function(int) onDeleteItem,
    required VoidCallback onDeleteMeal,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              iconMap[meal.icon] ?? Icons.restaurant,
              color: Colors.green,
            ),
            title: Text(meal.name,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
              meal.items.isEmpty
                  ? "No items added"
                  : "${meal.items.length} items • ${meal.totalCalories} kcal",
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.green),
                    onPressed: onAddItem),
                Icon(meal.isOpen
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down),
                IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: onDeleteMeal),
              ],
            ),
            onTap: onTap,
          ),
          if (meal.isOpen)
            for (int i = 0; i < meal.items.length; i++)
              _foodItem(meal.items[i], i, onEditItem, onDeleteItem),
        ],
      ),
    );
  }

  Widget _foodItem(
      MealItem item, int index, Function(int) onEdit, Function(int) onDelete) {
    return ListTile(
      title: Text(item.name),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${item.calories} kcal",
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.green)),
          PopupMenuButton(
            onSelected: (value) =>
                value == "edit" ? onEdit(index) : onDelete(index),
            itemBuilder: (_) => const [
              PopupMenuItem(value: "edit", child: Text("Edit")),
              PopupMenuItem(value: "delete", child: Text("Delete")),
            ],
          )
        ],
      ),
    );
  }

  /// ---------------- DIALOGS ----------------

  void _addNewMeal(BuildContext context) {
    final controller = TextEditingController();
    String icon = "snack";

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Meal"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: "Meal Name"),
            ),
            DropdownButtonFormField(
              value: icon,
              items: iconMap.keys
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => icon = v!,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                meals.add(Meal(
                    id: DateTime.now().toString(),
                    name: controller.text,
                    icon: icon,
                    items: []));
              });
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _addFoodItem(BuildContext context, Meal meal) {
    showDialog(
      context: context,
      builder: (_) => _FoodItemDialog(onSave: (n, c) {
        setState(() {
          meal.items.add(
              MealItem(id: DateTime.now().toString(), name: n, calories: c));
        });
      }),
    );
  }

  void _editFoodItem(BuildContext context, Meal meal, int index) {
    final item = meal.items[index];
    showDialog(
      context: context,
      builder: (_) => _FoodItemDialog(
        initialName: item.name,
        initialCalories: item.calories,
        onSave: (n, c) {
          setState(() =>
              meal.items[index] = MealItem(id: item.id, name: n, calories: c));
        },
      ),
    );
  }

  void _editGoalCalories(BuildContext context) {
    final controller = TextEditingController(text: goalCalories.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Goal"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() =>
                  goalCalories = int.tryParse(controller.text) ?? goalCalories);
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}

/// ---------------- FOOD ITEM DIALOG ----------------

class _FoodItemDialog extends StatefulWidget {
  final String? initialName;
  final int? initialCalories;
  final Function(String, int) onSave;

  const _FoodItemDialog(
      {this.initialName, this.initialCalories, required this.onSave});

  @override
  State<_FoodItemDialog> createState() => _FoodItemDialogState();
}

class _FoodItemDialogState extends State<_FoodItemDialog> {
  late TextEditingController name;
  late TextEditingController calories;

  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.initialName ?? "");
    calories =
        TextEditingController(text: widget.initialCalories?.toString() ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Food Item"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
              controller: name,
              decoration: const InputDecoration(labelText: "Name")),
          TextField(
              controller: calories,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Calories")),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            widget.onSave(
              name.text,
              int.tryParse(calories.text) ?? 0,
            );
            Navigator.pop(context);
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}
