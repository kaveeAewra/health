import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'todaymeal.dart';
import 'activity.dart';
import 'complete_profile.dart';
import 'progress.dart';
import 'water.dart';

/// ---------------- DUMMY ACTIVITY MODEL ----------------
class DummyActivity {
  final String name;
  final int calories;

  DummyActivity({required this.name, required this.calories});
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  /// ---------------- DUMMY DATA ----------------
  int caloriesIn = 1800;
  int waterCups = 5;

  /// Dummy activities (instead of Firebase)
  List<DummyActivity> activities = [
    DummyActivity(name: "Running", calories: 300),
    DummyActivity(name: "Cycling", calories: 250),
  ];

  /// ---------------- CALCULATIONS ----------------
  int get caloriesOut =>
      activities.fold(0, (sum, activity) => sum + activity.calories);

  int get netCalories => caloriesIn - caloriesOut;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7FDF7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ---------------- HEADER ----------------
              Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundImage: AssetImage("assets/profile.png"),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Good Morning!",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        DateFormat('EEEE, dd MMMM').format(DateTime.now()),
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 25),

              /// ---------------- CALORIES ----------------
              Row(
                children: [
                  Expanded(
                    child: CalorieCard(
                      label: "Calories In",
                      value: "$caloriesIn kcal",
                      icon: Icons.restaurant,
                      color: Colors.green.shade100,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CalorieCard(
                      label: "Calories Out",
                      value: "$caloriesOut kcal",
                      icon: Icons.local_fire_department,
                      color: Colors.orange.shade100,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// ---------------- NET + WATER ----------------
              Row(
                children: [
                  Expanded(
                    child: CalorieCard(
                      label: "Net Calories",
                      value: "$netCalories kcal",
                      icon: Icons.balance,
                      color: Colors.blue.shade100,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CalorieCard(
                      label: "Water Cups",
                      value: "$waterCups cups",
                      icon: Icons.local_drink,
                      color: Colors.blue.shade100,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// ---------------- QUICK ACTIONS ----------------
              const Text(
                "Quick Actions",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  QuickActionButton(
                    label: "Meals",
                    icon: Icons.restaurant,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TodaysMealsPage(),
                        ),
                      );
                    },
                  ),
                  QuickActionButton(
                    label: "Activity",
                    icon: Icons.directions_run,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ActivityWeightPage(),
                        ),
                      );
                    },
                  ),
                  QuickActionButton(
                    label: "Profile",
                    icon: Icons.person,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CompleteProfilePage(),
                        ),
                      );
                    },
                  ),
                  QuickActionButton(
                    label: "Water",
                    icon: Icons.local_drink,
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => WaterPage(initialCups: waterCups),
                        ),
                      );

                      if (result is int) {
                        setState(() => waterCups = result);
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      /// ---------------- BOTTOM NAV ----------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.green,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.show_chart), label: "Progress"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => Progress(
                  caloriesIn: caloriesIn,
                  caloriesOut: caloriesOut,
                  protein: 0,
                  proteinGoal: 0,
                  carbs: 0,
                  carbsGoal: 0,
                  fats: 0,
                  fatsGoal: 0,
                  water: waterCups,
                  waterGoal: 8,
                  weeklyCalories: const [],
                  weightTrend: const [],
                ),
              ),
            );
          }
        },
      ),
    );
  }
}

/// ================= REUSABLE WIDGETS =================

class CalorieCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const CalorieCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class QuickActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const QuickActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.green, size: 28),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
