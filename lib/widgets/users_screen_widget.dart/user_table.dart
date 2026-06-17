import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/users_model.dart';
import 'package:likeminds_admin/pages/user_screen/profile_tab/user_details.dart';

class UserTable extends StatelessWidget {
  final List<UserData> users;

  const UserTable({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 0.2, color: AppColors.likemindBlack),
      ),
      child: Column(
        children: [
          // Table Header
          _buildTableHeader(),
          const Divider(height: 1),
          // Table Rows
          ...users.asMap().entries.map((entry) {
            final index = entry.key;
            final user = entry.value;
            return Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UserDetails(userData: user),
                      ),
                    );
                  },
                  child: _buildTableRow(user),
                ),
                if (index < users.length - 1) const Divider(height: 1),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          _buildHeaderCell('ID', flex: 1),
          _buildHeaderCell('NAME', flex: 2),
          _buildHeaderCell('Email', flex: 3),
          _buildHeaderCell('DATE', flex: 2),
          _buildHeaderCell('Account Type', flex: 2),
          _buildHeaderCell('STATUS', flex: 2),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String title, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildTableRow(UserData user) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        children: [
          _buildDataCell(user.id, flex: 1),
          _buildDataCell(user.name, flex: 2),
          _buildDataCell(user.email, flex: 3),
          _buildDataCell(user.date, flex: 2),
          _buildDataCell(user.accountType, flex: 2),
          _buildStatusCell(user.status, flex: 2),
        ],
      ),
    );
  }

  Widget _buildDataCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        style: TextStyle(fontSize: 14, color: Colors.grey.shade800),
      ),
    );
  }

  Widget _buildStatusCell(UserStatus status, {int flex = 1}) {
    Color backgroundColor;
    Color textColor;

    switch (status) {
      case UserStatus.completed:
        backgroundColor = const Color(0xFFB2F5EA);
        textColor = const Color(0xFF047857);
        break;
      case UserStatus.processing:
        backgroundColor = const Color(0xFFDDD6FE);
        textColor = const Color(0xFF6B21A8);
        break;
      case UserStatus.rejected:
        backgroundColor = const Color(0xFFFECDD3);
        textColor = const Color(0xFFBE123C);
        break;
    }

    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          status.displayName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
