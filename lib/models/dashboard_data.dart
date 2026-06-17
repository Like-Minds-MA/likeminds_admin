import 'package:flutter/material.dart';
import 'package:likeminds_admin/models/dashboard_model.dart';

final List<DashboardStat> stats = [
  DashboardStat(
    title: 'Total User',
    value: '500',
    changePercentage: '8.5%',
    changeDescription: 'Up from yesterday',
    isPositive: true,
    icon: Icons.people,
    iconBackgroundColor: Color(0xFF7C4DFF),
  ),
  DashboardStat(
    title: 'Total Verified',
    value: '400',
    changePercentage: '1.3%',
    changeDescription: 'Up from past week',
    isPositive: true,
    icon: Icons.verified_user,
    iconBackgroundColor: Color(0xFFFFB74D),
  ),
  DashboardStat(
    title: 'Total Subscribed',
    value: '350',
    changePercentage: '4.3%',
    changeDescription: 'Down from yesterday',
    isPositive: false,
    icon: Icons.trending_up,
    iconBackgroundColor: Color(0xFF4DB6AC),
  ),
  DashboardStat(
    title: 'Total Pending',
    value: '100',
    changePercentage: '1.8%',
    changeDescription: 'Up from yesterday',
    isPositive: true,
    icon: Icons.pending,
    iconBackgroundColor: Color(0xFFFF8A80),
  ),
];
