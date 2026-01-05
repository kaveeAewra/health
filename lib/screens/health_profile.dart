import 'package:flutter/material.dart';

class HealthProfilePage extends StatefulWidget {
  const HealthProfilePage({super.key});

  @override
  State<HealthProfilePage> createState() => _HealthProfilePageState();
}

class _HealthProfilePageState extends State<HealthProfilePage> {
  /// ---------------- DUMMY LOCAL DATA ----------------
  String selectedGoal = "Weight loss";
  String selectedDiet = "Non-Veg";
  List<String> selectedAllergies = [];

  final List<String> allergies = [
    "Nuts",
    "Milk",
    "Gluten",
    "Shellfish",
    "Other",
  ];

  final TextEditingController weightController =
      TextEditingController(text: "65"); // dummy default

  /// ---------------- UI HELPERS ----------------
  Widget buildSelectableButton({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? Colors.green : Colors.grey.shade300,
          ),
          color: selected ? Colors.green.shade100 : Colors.white,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.green : Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget buildDietCard(String label, IconData icon) {
    final bool selected = selectedDiet == label;

    return GestureDetector(
      onTap: () => setState(() => selectedDiet = label),
      child: Container(
        width: 90,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: selected ? Colors.green.shade100 : Colors.white,
          border: Border.all(
            color: selected ? Colors.green : Colors.grey.shade300,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: selected ? Colors.green : Colors.grey),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: selected ? Colors.green : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void toggleAllergy(String item) {
    setState(() {
      selectedAllergies.contains(item)
          ? selectedAllergies.remove(item)
          : selectedAllergies.add(item);
    });
  }

  /// ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7FDF7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Your Health Profile",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---------------- GOAL ----------------
            const Text(
              "What is your primary goal?",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              children: [
                buildSelectableButton(
                  label: "Weight loss",
                  selected: selectedGoal == "Weight loss",
                  onTap: () => setState(() => selectedGoal = "Weight loss"),
                ),
                buildSelectableButton(
                  label: "Weight gain",
                  selected: selectedGoal == "Weight gain",
                  onTap: () => setState(() => selectedGoal = "Weight gain"),
                ),
                buildSelectableButton(
                  label: "Maintenance",
                  selected: selectedGoal == "Maintenance",
                  onTap: () => setState(() => selectedGoal = "Maintenance"),
                ),
              ],
            ),

            const SizedBox(height: 25),

            /// ---------------- TARGET WEIGHT ----------------
            const Text(
              "Target weight",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: weightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "e.g. 65",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "kg",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            /// ---------------- DIET ----------------
            const Text(
              "Choose your dietary preference",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildDietCard("Vegetarian", Icons.eco),
                buildDietCard("Non-Veg", Icons.restaurant),
                buildDietCard("Vegan", Icons.spa),
              ],
            ),

            const SizedBox(height: 30),

            /// ---------------- ALLERGIES ----------------
            const Text(
              "Do you have any food allergies?",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: allergies
                  .map(
                    (item) => buildSelectableButton(
                      label: item,
                      selected: selectedAllergies.contains(item),
                      onTap: () => toggleAllergy(item),
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 40),

            /// ---------------- FINISH ----------------
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  // Dummy save – no backend
                  debugPrint("Goal: $selectedGoal");
                  debugPrint("Diet: $selectedDiet");
                  debugPrint("Target Weight: ${weightController.text}");
                  debugPrint("Allergies: $selectedAllergies");

                  Navigator.pop(context);
                },
                child: const Text(
                  "Finish & Go to App",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
