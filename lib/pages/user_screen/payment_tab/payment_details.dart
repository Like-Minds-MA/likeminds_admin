import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/users_model.dart';

class UserPaymentDetails extends StatelessWidget {
  final List<UserData> users;

  const UserPaymentDetails({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        //border: Border.all(width: 0.2, color: AppColors.likemindBlack),
      ),
      child: Column(
        children: [
          // Header
          _buildTableHeader(),
          const Divider(height: 1),

          // Rows (NO FILTERING)
          ...users.asMap().entries.map((entry) {
            final index = entry.key;
            final user = entry.value;

            return Column(
              children: [
                _buildTableRow(user),
                if (index < users.length - 1) const Divider(height: 1),
              ],
            );
          }),
        ],
      ),
    );
  }

  // ================= HEADER =================

  Widget _buildTableHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          _headerCell('Date', flex: 1),
          _headerCell('Time', flex: 2),
          _headerCell('ID', flex: 3),
          _headerCell('Amount', flex: 2),
          _headerCell('Pack', flex: 2),
          _headerCell('STATUS', flex: 2),
        ],
      ),
    );
  }

  Widget _headerCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // ================= ROW =================

  Widget _buildTableRow(UserData user) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        children: [
          _dataCell(user.email, flex: 1),
          _dataCell(user.name, flex: 2),
          _dataCell(user.id, flex: 3),
          _dataCell(user.date, flex: 2),
          _dataCell(user.accountType, flex: 2),
          _statusCell(user.status, flex: 2),
        ],
      ),
    );
  }

  Widget _dataCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        style: TextStyle(fontSize: 14, color: Colors.grey.shade800),
      ),
    );
  }

  // ================= STATUS =================

  Widget _statusCell(UserStatus status, {int flex = 1}) {
    late Color bgColor;
    late Color textColor;

    switch (status) {
      case UserStatus.completed:
        bgColor = const Color(0xFFB2F5EA);
        textColor = const Color(0xFF047857);
        break;
      case UserStatus.processing:
        bgColor = const Color(0xFFDDD6FE);
        textColor = const Color(0xFF6B21A8);
        break;
      case UserStatus.rejected:
        bgColor = const Color(0xFFFECDD3);
        textColor = const Color(0xFFBE123C);
        break;
    }

    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: bgColor,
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
