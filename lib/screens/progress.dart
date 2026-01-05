import 'package:flutter/material.dart';

class Progress extends StatelessWidget {
  final int caloriesIn;
  final int caloriesOut;

  final int protein;
  final int proteinGoal;

  final int carbs;
  final int carbsGoal;

  final int fats;
  final int fatsGoal;

  final int water;
  final int waterGoal;

  final List<double> weeklyCalories;
  final List<double> weightTrend;

  const Progress({
    super.key,
    required this.caloriesIn,
    required this.caloriesOut,
    required this.protein,
    required this.proteinGoal,
    required this.carbs,
    required this.carbsGoal,
    required this.fats,
    required this.fatsGoal,
    required this.water,
    required this.waterGoal,
    required this.weeklyCalories,
    required this.weightTrend,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Progress'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Weekly Calories
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Weekly Calories",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 180,
                        child: CustomBarChart(
                          data: weeklyCalories,
                          labels: const ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Weight Trend
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Weight Trend",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 180,
                        child: CustomLineChart(
                          data: weightTrend,
                          labels: List.generate(
                              weightTrend.length, (i) => 'W${i + 1}'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Today's Summary
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Today's Summary",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildSummaryItem("Calories In", "$caloriesIn kcal"),
                          _buildSummaryItem(
                              "Calories Out", "$caloriesOut kcal"),
                          _buildSummaryItem(
                              "Net", "${caloriesIn - caloriesOut} kcal"),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildSummaryItem(
                              "Protein", "$protein/$proteinGoal g"),
                          _buildSummaryItem("Carbs", "$carbs/$carbsGoal g"),
                          _buildSummaryItem("Fats", "$fats/$fatsGoal g"),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: _buildSummaryItem(
                            "Water", "$water/$waterGoal glasses"),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Monthly Progress Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.green, Colors.teal],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  "This Month's Progress\nYou are 0.8 kg closer to your goal!\nYou've stayed within your calorie goal for 5 of the last 7 days.",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// Custom Bar Chart Widget
class CustomBarChart extends StatelessWidget {
  final List<double> data;
  final List<String> labels;

  const CustomBarChart({
    super.key,
    required this.data,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Center(child: Text("No data available"));
    }

    final maxValue = data.reduce((a, b) => a > b ? a : b);
    const double barWidth = 30.0;
    const double spacing = 10.0;

    return Column(
      children: [
        // Bars
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(data.length, (index) {
              final heightPercentage = data[index] / maxValue;
              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: barWidth,
                    height: 120 * heightPercentage,
                    decoration: BoxDecoration(
                      color: index == data.length - 1
                          ? Colors.green
                          : Colors.green.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        data[index].toInt().toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              );
            }),
          ),
        ),

        // Labels
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(labels.length, (index) {
            return SizedBox(
              width: barWidth,
              child: Center(
                child: Text(
                  labels[index],
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// Custom Line Chart Widget
class CustomLineChart extends StatelessWidget {
  final List<double> data;
  final List<String> labels;

  const CustomLineChart({
    super.key,
    required this.data,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    if (data.length < 2) {
      return const Center(child: Text("Not enough data"));
    }

    final minValue = data.reduce((a, b) => a < b ? a : b);
    final maxValue = data.reduce((a, b) => a > b ? a : b);
    final range = maxValue - minValue;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        children: [
          // Chart area
          Expanded(
            child: CustomPaint(
              size: Size(double.infinity, 100),
              painter: _LineChartPainter(
                data: data,
                minValue: minValue,
                range: range,
              ),
            ),
          ),

          // Labels
          Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(labels.length, (index) {
                return Text(
                  labels[index],
                  style: const TextStyle(fontSize: 12),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<double> data;
  final double minValue;
  final double range;

  _LineChartPainter({
    required this.data,
    required this.minValue,
    required this.range,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.length < 2) return;

    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    final path = Path();

    for (int i = 0; i < data.length; i++) {
      final x = (i / (data.length - 1)) * size.width;
      final y = size.height -
          ((data[i] - minValue) / range) * size.height * 0.8 -
          size.height * 0.1;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }

      // Draw dot at each point
      canvas.drawCircle(Offset(x, y), 4, dotPaint);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
