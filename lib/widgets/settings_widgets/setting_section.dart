import 'package:flutter/material.dart';
import 'package:likeminds_admin/widgets/settings_widgets/settings_model.dart';

class SettingsSection extends StatelessWidget {
  final SettingsCategory category;
  final Widget child;

  const SettingsSection({
    super.key,
    required this.category,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_buildHeader(), _buildContent()],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade100, width: 1),
        ),
      ),
      child: Row(
        children: [
          _buildIcon(),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.displayName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  category.description,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    IconData iconData;
    Color iconColor;

    switch (category) {
      case SettingsCategory.notifications:
        iconData = Icons.notifications_outlined;
        iconColor = const Color(0xFF4A148C);
        break;
      case SettingsCategory.security:
        iconData = Icons.security_outlined;
        iconColor = Colors.orange;
        break;
      case SettingsCategory.privacy:
        iconData = Icons.lock_outline;
        iconColor = Colors.blue;
        break;
      case SettingsCategory.preferences:
        iconData = Icons.tune_outlined;
        iconColor = Colors.green;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: iconColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(iconData, color: iconColor, size: 24),
    );
  }

  Widget _buildContent() {
    return Padding(padding: const EdgeInsets.all(24), child: child);
  }
}
