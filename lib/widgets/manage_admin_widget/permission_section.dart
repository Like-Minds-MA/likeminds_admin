import 'package:flutter/material.dart';
import 'package:likeminds_admin/widgets/manage_admin_widget/admin_model.dart';

class PermissionSelector extends StatelessWidget {
  final List<AdminPermission> selectedPermissions;
  final Function(List<AdminPermission>) onChanged;

  const PermissionSelector({
    super.key,
    required this.selectedPermissions,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Permissions',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: AdminPermission.values.map((permission) {
              final isSelected = selectedPermissions.contains(permission);
              return _buildPermissionItem(permission, isSelected);
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPermissionItem(AdminPermission permission, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Checkbox(
            value: isSelected,
            onChanged: (value) {
              final newPermissions = List<AdminPermission>.from(
                selectedPermissions,
              );
              if (value == true) {
                newPermissions.add(permission);
              } else {
                newPermissions.remove(permission);
              }
              onChanged(newPermissions);
            },
            activeColor: const Color(0xFF4A148C),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  permission.displayName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  permission.description,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
