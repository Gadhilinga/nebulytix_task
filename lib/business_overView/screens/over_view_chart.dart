import 'package:dairyproduct/app_colors.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class OverViewChart extends StatelessWidget {
  const OverViewChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.appBg,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Text(
                "Business overview",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Spacer(),
              Text(
                "Filters ",
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.black87),
            ],
          ),

          const SizedBox(height: 6),
          CustomProgressBar(progress: 0.2),

          const SizedBox(height: 24),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 20, bottom: 20, left: 20),
                child: _donutChart(),
              ),
              const SizedBox(width: 40),
              _quickReview(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _donutChart() {
    return SizedBox(
      height: 150,
      width: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              startDegreeOffset: -90,
              sectionsSpace: 6,
              centerSpaceRadius: 52,
              sections: [
                PieChartSectionData(
                  value: 45,
                  color: const Color(0xFF6C7BFF), // blue
                  radius: 60,
                  showTitle: false,
                ),
                PieChartSectionData(
                  value: 35,
                  color: const Color(0xFF6FD39B), // green
                  radius: 54,
                  showTitle: false,
                ),
                PieChartSectionData(
                  value: 20,
                  color: const Color(0xFFFFB347), // orange
                  radius: 48,
                  showTitle: false,
                ),
              ],
            ),
          ),

          const Text(
            "66",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _quickReview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quick Review",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        _reviewRow(
          color: const Color(0xFF6C7BFF),
          title: "cow rents",
          value: "+25",
          up: true,
        ),
        const SizedBox(height: 8),

        _reviewRow(
          color: const Color(0xFF6FD39B),
          title: "orders",
          value: "12",
          up: false,
        ),
        const SizedBox(height: 8),

        _reviewRow(
          color: const Color(0xFFFFB347),
          title: "Donations",
          value: "+3",
          up: true,
        ),
      ],
    );
  }

  Widget _reviewRow({
    required Color color,
    required String title,
    required String value,
    required bool up,
  }) {
    return SizedBox(
      width: 110,
      child: Row(
        children: [
          Icon(Icons.circle, size: 8, color: color),
          const SizedBox(width: 6),

          Expanded(child: Text(title, style: const TextStyle(fontSize: 12))),

          Text(value),
          const SizedBox(width: 4),
          Icon(
            up ? Icons.arrow_upward : Icons.arrow_downward,
            color: up ? Colors.green : Colors.red,
            size: 14,
          ),
        ],
      ),
    );
  }
}

class CustomProgressBar extends StatelessWidget {
  final double progress; // 0.0 to 1.0

  const CustomProgressBar({super.key, this.progress = 0.5});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 6),
        Stack(
          children: [
            // Background bar
            Container(
              height: 3,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            // Foreground progress
            Container(
              height: 3,
              width: MediaQuery.of(context).size.width * progress,
              decoration: BoxDecoration(
                color: AppColors.appBarGreen,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
