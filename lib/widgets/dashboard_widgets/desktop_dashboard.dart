import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/constant/api/login_api.dart';
import 'package:likeminds_admin/models/dashboard_data.dart' show stats;
import 'package:likeminds_admin/widgets/dashboard_widgets/revenue_chat.dart';
import 'package:likeminds_admin/widgets/dashboard_widgets/stat_grid_card.dart';

class DesktopDashboardHome extends StatelessWidget {
  const DesktopDashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildStatsGrid(),
          const SizedBox(height: 32),
          RevenueChart(selectedMonth: 'October', onMonthChanged: (_) {}),
        ],
      ),
    );
  }

  Widget buildStatsGrid() {
    return Padding(
      padding: const EdgeInsets.only(left: 30.0, right: 30.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Responsive grid
          final crossAxisCount = constraints.maxWidth > 1290
              ? 4
              : constraints.maxWidth < 1290
              ? 2
              : 1;

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              childAspectRatio: 1.5,
            ),
            itemCount: stats.length,
            itemBuilder: (context, index) {
              return StatCard(stat: stats[index]);
            },
          );
        },
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:likeminds_admin/constant/colors.dart';
// import 'package:likeminds_admin/models/dashboard_data.dart';
// import 'package:likeminds_admin/pages/eros_screen.dart';
// import 'package:likeminds_admin/pages/user_screen/users_screen.dart';
// import 'package:likeminds_admin/widgets/dashboard_widgets/desktop_header_dashuser.dart';
// import 'package:likeminds_admin/widgets/dashboard_widgets/revenue_chat.dart';
// import 'package:likeminds_admin/widgets/dashboard_widgets/stat_grid_card.dart'
//     hide RevenueChart;
// import 'package:likeminds_admin/widgets/sidebar_menu.dart';

// class DesktopDashboard extends StatefulWidget {
//   const DesktopDashboard({super.key});

//   @override
//   State<DesktopDashboard> createState() => _DesktopDashboardState();
// }

// class _DesktopDashboardState extends State<DesktopDashboard> {
//   String _selectedRoute = '/dashboard';
//   String _selectedMonth = 'October';

//   // void _onMenuItemSelected(String route) {
//   //   if (route == '/eros') {
//   //     Navigator.push(
//   //       context,
//   //       MaterialPageRoute(builder: (context) => const ErosScreen()),
//   //     );
//   //   } else {
//   //     setState(() {
//   //       _selectedRoute = route;
//   //     });
//   //   }
//   // }

//   void _onMenuItemSelected(String route) {
//     if (_selectedRoute == route) return;

//     setState(() {
//       _selectedRoute = route;
//     });

//     Navigator.pushNamed(context, route);
//   }

//   void _onMonthChanged(String month) {
//     setState(() {
//       _selectedMonth = month;
//     });
//   }

//   // Map each route to a page widget
//   Widget _getPageForRoute(String route) {
//     switch (route) {
//       case '/dashboard':
//         return _buildDashboardContent();
//       case '/users':
//         return const UsersScreen();
//       case '/eros':
//         return const ErosScreen();
//       default:
//         return Center(child: Text('Page not found: $route'));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         SidebarMenu(
//           selectedRoute: _selectedRoute,
//           onMenuItemSelected: _onMenuItemSelected,
//         ),

//         // Main Content Area
//         Expanded(
//           child: Column(
//             children: [
//               // Top Bar
//               DesktopHeaderDashuser(),
//               const SizedBox(height: 30),

//               // Content (does not rebuild sidebar)
//               Expanded(
//                 child: AnimatedSwitcher(
//                   duration: const Duration(milliseconds: 300),
//                   child: _getPageForRoute(_selectedRoute),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildDashboardContent() {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           buildStatsGrid(),
//           const SizedBox(height: 32),
//           RevenueChart(
//             selectedMonth: _selectedMonth,
//             onMonthChanged: _onMonthChanged,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildStatsGrid() {
//     return Padding(
//       padding: const EdgeInsets.only(left: 30.0, right: 30.0),
//       child: LayoutBuilder(
//         builder: (context, constraints) {
//           // Responsive grid
//           final crossAxisCount = constraints.maxWidth > 1290
//               ? 4
//               : constraints.maxWidth < 1290
//               ? 2
//               : 1;

//           return GridView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: crossAxisCount,
//               crossAxisSpacing: 24,
//               mainAxisSpacing: 24,
//               childAspectRatio: 1.5,
//             ),
//             itemCount: stats.length,
//             itemBuilder: (context, index) {
//               return StatCard(stat: stats[index]);
//             },
//           );
//         },
//       ),
//     );
//   }
// }
