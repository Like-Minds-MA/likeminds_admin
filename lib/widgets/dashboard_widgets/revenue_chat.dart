import 'package:flutter/material.dart';

class RevenueChart extends StatelessWidget {
  final String selectedMonth;
  final Function(String) onMonthChanged;

  const RevenueChart({
    super.key,
    required this.selectedMonth,
    required this.onMonthChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30.0, right: 30.0),
      child: Card(
        elevation: 0.5,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Revenue',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedMonth,
                        icon: const Icon(Icons.keyboard_arrow_down, size: 20),
                        items: const [
                          DropdownMenuItem(
                            value: 'October',
                            child: Text('October'),
                          ),
                          DropdownMenuItem(
                            value: 'September',
                            child: Text('September'),
                          ),
                          DropdownMenuItem(
                            value: 'August',
                            child: Text('August'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) onMonthChanged(value);
                        },
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // Chart Area
              SizedBox(
                height: 300,
                child: CustomPaint(
                  painter: AreaChartPainter(),
                  child: Container(),
                ),
              ),
              const SizedBox(height: 24),
              // Legend
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildLegendItem('Total Users', const Color(0xFFFF8A80)),
                  const SizedBox(width: 32),
                  _buildLegendItem('Premium', const Color(0xFFB39DDB)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class AreaChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = const Color(0xFFFF8A80).withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final paint2 = Paint()
      ..color = const Color(0xFFB39DDB).withOpacity(0.6)
      ..style = PaintingStyle.fill;

    // Draw area chart paths
    final path1 = Path();
    final path2 = Path();

    // Sample data points for Total Users (coral/orange)
    final points1 = [
      Offset(0, size.height * 0.7),
      Offset(size.width * 0.15, size.height * 0.5),
      Offset(size.width * 0.3, size.height * 0.6),
      Offset(size.width * 0.45, size.height * 0.4),
      Offset(size.width * 0.6, size.height * 0.2),
      Offset(size.width * 0.75, size.height * 0.5),
      Offset(size.width * 0.9, size.height * 0.4),
      Offset(size.width, size.height * 0.3),
    ];

    // Sample data points for Premium (purple)
    final points2 = [
      Offset(0, size.height * 0.8),
      Offset(size.width * 0.15, size.height * 0.4),
      Offset(size.width * 0.3, size.height * 0.5),
      Offset(size.width * 0.45, size.height * 0.6),
      Offset(size.width * 0.6, size.height * 0.5),
      Offset(size.width * 0.75, size.height * 0.3),
      Offset(size.width * 0.9, size.height * 0.2),
      Offset(size.width, size.height * 0.1),
    ];

    // Draw Total Users area
    path1.moveTo(0, size.height);
    for (var point in points1) {
      path1.lineTo(point.dx, point.dy);
    }
    path1.lineTo(size.width, size.height);
    path1.close();
    canvas.drawPath(path1, paint1);

    // Draw Premium area
    path2.moveTo(0, size.height);
    for (var point in points2) {
      path2.lineTo(point.dx, point.dy);
    }
    path2.lineTo(size.width, size.height);
    path2.close();
    canvas.drawPath(path2, paint2);

    // Draw grid lines
    final gridPaint = Paint()
      ..color = Colors.grey.shade200
      ..strokeWidth = 1;

    for (var i = 0; i <= 5; i++) {
      final y = size.height * i / 5;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
