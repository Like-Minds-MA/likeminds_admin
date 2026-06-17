import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/constant/drawer_list.dart';

class MobileDrawer extends StatelessWidget {
  final String selectedRoute;
  final Function(String) onMenuItemSelected;

  const MobileDrawer({
    super.key,
    required this.selectedRoute,
    required this.onMenuItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.likemindPurple,
      child: Padding(
        padding: const EdgeInsets.only(left: 30.0),
        child: ListView(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.close, color: AppColors.likemindWhite),
              ),
            ),
            for (int i = 0; i < drawerIcon.length; i++)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: selectedRoute == drawerRoute[i]
                      ? AppColors.likemindWhite.withOpacity(0.15)
                      : null,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  leading: Icon(drawerIcon[i], color: AppColors.likemindWhite),
                  title: Text(
                    drawerList[i],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.likemindWhite,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    onMenuItemSelected(drawerRoute[i]);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
