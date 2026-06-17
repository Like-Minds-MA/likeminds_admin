import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

late final String otpEmail;
late final String apiMessage;
late final bool apiSuccess;

class AppColors {
  // Background
  static const Color backgroundColor = Color(0xFFf4e8ff);
  static const Color likemindPurple = Color(0xFF4A148C);
  static const Color likemindWhite = Colors.white;
  static const Color likemindGrey = Colors.grey;
  static const Color likemindRed = Colors.red;
  static const Color likemindGreen = Colors.green;
  static const Color likemindBlack = Colors.black;
}

String formatDate(DateTime date) => DateFormat('dd MMM yyyy').format(date);
//String superAdminId = '';
