import 'package:flutter/material.dart';
import 'package:likeminds_admin/models/user_profile.dart';

class ProfileTabBar extends StatelessWidget {
  final ProfileTab selectedTab;
  final Function(ProfileTab) onTabSelected;

  const ProfileTabBar({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: ProfileTab.values.map((tab) {
            final isSelected = selectedTab == tab;
            return _buildTab(tab, isSelected);
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildTab(ProfileTab tab, bool isSelected) {
    return GestureDetector(
      onTap: () => onTabSelected(tab),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? const Color(0xFFE91E63) : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Text(
          tab.displayName,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? const Color(0xFFE91E63) : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }
}
