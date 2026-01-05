import 'package:flutter/material.dart';

class ActivityWeightPage extends StatefulWidget {
  const ActivityWeightPage({super.key});

  @override
  State<ActivityWeightPage> createState() => _ActivityWeightPageState();
}

/// ------------------ MODELS ------------------
class Activity {
  String id;
  String title;
  int duration; // minutes
  int calories;

  Activity({
    required this.id,
    required this.title,
    required this.duration,
    required this.calories,
  });
}

class WeightEntry {
  String id;
  double weight; // kg
  DateTime date;

  WeightEntry({
    required this.id,
    required this.weight,
    required this.date,
  });
}

class _ActivityWeightPageState extends State<ActivityWeightPage> {
  /// ------------------ DUMMY DATA ------------------
  List<Activity> activities = [
    Activity(id: '1', title: 'Running', duration: 30, calories: 250),
    Activity(id: '2', title: 'Cycling', duration: 45, calories: 400),
  ];

  WeightEntry? currentWeight = WeightEntry(
    id: 'w1',
    weight: 72.5,
    date: DateTime.now(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7FDF7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Activity & Weight",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _activitySection(),
            const SizedBox(height: 20),
            _weightSection(),
          ],
        ),
      ),
    );
  }

  /// ------------------ ACTIVITY SECTION ------------------
  Widget _activitySection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 8, spreadRadius: 2)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Today's Activities",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          for (var activity in activities) ...[
            buildActivityTile(
              title: activity.title,
              duration: "${activity.duration} min",
              calories: "-${activity.calories} kcal",
              onEdit: () => _editActivity(activity),
              onDelete: () => _deleteActivity(activity),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: _addActivity,
              child: const Text(
                "+ Add Activity",
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildActivityTile({
    required String title,
    required String duration,
    required String calories,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            Text(duration, style: TextStyle(color: Colors.grey.shade600)),
          ]),
          Row(
            children: [
              Text(calories,
                  style: const TextStyle(
                      color: Colors.red, fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: onEdit,
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: onDelete,
              ),
            ],
          )
        ],
      ),
    );
  }

  /// ------------------ WEIGHT SECTION ------------------
  Widget _weightSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 8, spreadRadius: 2)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Weight",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.yellow.shade50,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text("Current Weight",
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text(
                    currentWeight != null ? "${currentWeight!.weight} kg" : "-",
                    style: const TextStyle(
                        fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currentWeight != null
                        ? "Last updated: ${currentWeight!.date.toLocal().toString().split(' ')[0]}"
                        : "",
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ]),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: _addWeight,
              child: const Text(
                "+ Add Weight",
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ------------------ ACTIONS ------------------
  void _addActivity() {
    final titleController = TextEditingController();
    final durationController = TextEditingController();
    final caloriesController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Activity"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Title")),
            TextField(
                controller: durationController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Duration (min)")),
            TextField(
                controller: caloriesController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Calories")),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              setState(() {
                activities.add(
                  Activity(
                    id: DateTime.now().toString(),
                    title: titleController.text,
                    duration: int.tryParse(durationController.text) ?? 0,
                    calories: int.tryParse(caloriesController.text) ?? 0,
                  ),
                );
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void _editActivity(Activity activity) {
    final titleController = TextEditingController(text: activity.title);
    final durationController =
        TextEditingController(text: activity.duration.toString());
    final caloriesController =
        TextEditingController(text: activity.calories.toString());

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Activity"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController),
            TextField(
                controller: durationController,
                keyboardType: TextInputType.number),
            TextField(
                controller: caloriesController,
                keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              setState(() {
                activity.title = titleController.text;
                activity.duration = int.tryParse(durationController.text) ?? 0;
                activity.calories = int.tryParse(caloriesController.text) ?? 0;
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void _deleteActivity(Activity activity) {
    setState(() => activities.remove(activity));
  }

  void _addWeight() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Weight"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: "Weight (kg)"),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              setState(() {
                currentWeight = WeightEntry(
                  id: DateTime.now().toString(),
                  weight: double.tryParse(controller.text) ?? 0,
                  date: DateTime.now(),
                );
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}
