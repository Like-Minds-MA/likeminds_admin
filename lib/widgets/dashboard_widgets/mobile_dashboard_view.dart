import 'package:flutter/material.dart';
import 'package:likeminds_admin/models/dashboard_data.dart';
import 'package:likeminds_admin/widgets/dashboard_widgets/revenue_chat.dart';
import 'package:likeminds_admin/widgets/dashboard_widgets/stat_grid_card.dart';

class MobileDashboardView extends StatefulWidget {
  const MobileDashboardView({super.key});

  @override
  State<MobileDashboardView> createState() => _MobileDashboardViewState();
}

class _MobileDashboardViewState extends State<MobileDashboardView> {
  String _selectedMonth = 'October';

  void _onMonthChanged(String month) {
    setState(() {
      _selectedMonth = month;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatsGrid(),
                const SizedBox(height: 32),
                RevenueChart(
                  selectedMonth: _selectedMonth,
                  onMonthChanged: _onMonthChanged,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Wrap(
        spacing: 24,
        runSpacing: 24,
        children: stats
            .map(
              (stat) => SizedBox(
                width: 180,
                height: 130,
                child: StatCard(stat: stat),
              ),
            )
            .toList(),
      ),
    );
  }
}
