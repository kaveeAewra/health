import 'package:flutter/material.dart';
import 'health_profile.dart';

class CompleteProfilePage extends StatefulWidget {
  @override
  _CompleteProfilePageState createState() => _CompleteProfilePageState();
}

class _CompleteProfilePageState extends State<CompleteProfilePage> {
  int age = 25;
  int height = 175;
  int weight = 70;

  String gender = "Male";
  String activityLevel = "Low";

  List<String> selectedConditions = [];

  final List<String> conditions = [
    "Diabetes",
    "Hypertension",
    "Thyroid",
    "Gastritis",
    "Kidney disease",
    "Heart disease",
    "Other",
    "None",
  ];

  void toggleCondition(String condition) {
    setState(() {
      if (condition == "None") {
        selectedConditions.clear();
        selectedConditions.add("None");
      } else {
        selectedConditions.remove("None");

        if (selectedConditions.contains(condition)) {
          selectedConditions.remove(condition);
        } else {
          selectedConditions.add(condition);
        }
      }
    });
  }

  Widget buildSelectableBox({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 18),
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

  Widget buildActivityButton(String label, IconData icon) {
    bool isSelected = activityLevel == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          activityLevel = label;
        });
      },
      child: Container(
        width: 90,
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey.shade300,
          ),
          color: isSelected ? Colors.green.shade100 : Colors.white,
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.green : Colors.grey),
            SizedBox(height: 6),
            Text(label,
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.green : Colors.black87)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF7FDF7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Complete Your Profile",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("This helps us personalize your health plan.",
                style: TextStyle(color: Colors.grey)),

            SizedBox(height: 22),

            /// AGE + GENDER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Age", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Gender", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: age.toString(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onChanged: (v) => age = int.tryParse(v) ?? age,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildSelectableBox(
                        label: "Male",
                        selected: gender == "Male",
                        onTap: () => setState(() => gender = "Male"),
                      ),
                      buildSelectableBox(
                        label: "Female",
                        selected: gender == "Female",
                        onTap: () => setState(() => gender = "Female"),
                      ),
                    ],
                  ),
                )
              ],
            ),

            SizedBox(height: 20),

            /// HEIGHT + WEIGHT
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Height (cm)",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Weight (kg)",
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: height.toString(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onChanged: (v) => height = int.tryParse(v) ?? height,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    initialValue: weight.toString(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onChanged: (v) =>
                        weight = double.tryParse(v) as int? ?? weight,
                  ),
                ),
              ],
            ),

            SizedBox(height: 28),

            /// ACTIVITY LEVEL
            Text("Daily Activity Level",
                style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildActivityButton("Low", Icons.airline_stops),
                buildActivityButton("Medium", Icons.directions_run),
                buildActivityButton("High", Icons.fitness_center),
              ],
            ),

            SizedBox(height: 28),

            /// HEALTH CONDITIONS
            Text("Any Existing Health Conditions?",
                style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: conditions
                  .map((c) => buildSelectableBox(
                        label: c,
                        selected: selectedConditions.contains(c),
                        onTap: () => toggleCondition(c),
                      ))
                  .toList(),
            ),

            SizedBox(height: 40),

            /// CONTINUE BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HealthProfilePage(),
                    ),
                  );
                },
                child: Text("Continue",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
