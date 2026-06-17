import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/api/login_api.dart';

class SetupPasswordScreen extends StatefulWidget {
  const SetupPasswordScreen({super.key});

  @override
  State<SetupPasswordScreen> createState() => _SetupPasswordScreenState();
}

class _SetupPasswordScreenState extends State<SetupPasswordScreen> {
  final uid = SetupSession.uid;
  final token = SetupSession.token;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));

    // await ApiClient.setupPassword(...);
    // SetupSession.clear();
    // context.go('/login');
  }
}
