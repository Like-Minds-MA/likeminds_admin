import 'package:flutter/material.dart';
import 'package:likeminds_admin/models/dashboard_model.dart';
import 'package:likeminds_admin/models/sidebar_module_model/permission_module_model.dart';

class SidebarMenu extends StatelessWidget {
  final String selectedRoute;
  final Function(String) onMenuItemSelected;
  final List<PermissionModuleModel> modules;

  // permission check
  bool hasAccess(String route) {
    final slug = route.replaceFirst("/", "");

    return modules.any((m) => m.slug == slug && m.isActive);
  }

  const SidebarMenu({
    super.key,
    required this.selectedRoute,
    required this.onMenuItemSelected,
    required this.modules,
  });

  static const List<MenuItem> menuItems = [
    MenuItem(title: 'Dashboard', icon: Icons.dashboard, route: '/dashboard'),
    MenuItem(
      title: 'Users',
      icon: Icons.people,
      route: '/users',
      hasSubmenu: true,
    ),
    MenuItem(
      title: 'Eros',
      icon: Icons.favorite,
      route: '/eros',
      hasSubmenu: true,
    ),
    MenuItem(title: 'Roses', icon: Icons.local_florist, route: '/roses'),
    MenuItem(
      title: 'Transactions',
      icon: Icons.credit_card,
      route: '/transactions',
    ),
    MenuItem(title: 'Reports', icon: Icons.bar_chart, route: '/reports'),
    MenuItem(
      title: 'Manage Admins',
      icon: Icons.admin_panel_settings,
      route: '/manage-admins',
      hasSubmenu: true,
    ),
    MenuItem(
      title: 'Notifications',
      icon: Icons.notifications,
      route: '/notifications',
    ),
    MenuItem(title: 'Settings', icon: Icons.settings, route: '/settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredItems = menuItems
        .where((item) => hasAccess(item.route))
        .toList();
    return Material(
      type: MaterialType.transparency,
      child: Container(
        width: 250,
        color: const Color(0xFF4A148C),
        child: Column(
          children: [
            // Logo
            Container(
              padding: const EdgeInsets.all(24),
              child: Image.asset(scale: 30, 'logo_transparent.png'),
            ),
            //const Divider(color: Colors.white24, height: 1),
            // Menu Items
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                //itemCount: menuItems.length,
                itemCount: filteredItems.length,
                itemBuilder: (context, index) {
                  //final item = menuItems[index];
                  final item = filteredItems[index];
                  final isSelected = selectedRoute == item.route;
                  return _buildMenuItem(item, isSelected);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(MenuItem item, bool isSelected) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(item.icon, color: Colors.white, size: 22),
        title: Text(
          item.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: item.hasSubmenu
            ? const Icon(Icons.chevron_right, color: Colors.white70, size: 20)
            : null,
        onTap: () => onMenuItemSelected(item.route),
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }
}
