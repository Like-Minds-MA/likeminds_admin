import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/models/sidebar_module_model/permission_module_model.dart';
import 'package:likeminds_admin/widgets/sidebar_menu.dart';
import 'package:likeminds_admin/widgets/dashboard_widgets/desktop_header_dashuser.dart';

class DashboardShell extends StatefulWidget {
  final Widget child;
  const DashboardShell({super.key, required this.child});

  @override
  State<DashboardShell> createState() => _DashboardShellState();
}

class _DashboardShellState extends State<DashboardShell> {
  List<PermissionModuleModel> modules = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadPermissions();
  }

  Future<void> loadPermissions() async {
    try {
      final result = await ApiClient.getModules();
      if (!mounted) return;
      setState(() {
        modules = result;
        isLoading = false;
      });
      //print("Modules loaded: ${modules.length}");
    } catch (e) {
      //print("Permission load error: $e");
      if (!mounted) return;
      setState(() => isLoading = false);
    }
    //modules = await ApiClient.getModules();
  }

  @override
  Widget build(BuildContext context) {
    //final location = GoRouterState.of(context).uri.toString();
    final location = GoRouterState.of(context).matchedLocation;
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      body: Row(
        children: [
          SidebarMenu(
            selectedRoute: location,
            onMenuItemSelected: (route) => context.go(route),
            modules: modules,
          ),
          Expanded(
            child: Column(
              children: [
                DesktopHeaderDashuser(),
                Expanded(child: widget.child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:likeminds_admin/pages/eros_screen.dart';
// import 'package:likeminds_admin/pages/user_screen/users_screen.dart';

// import 'package:likeminds_admin/widgets/dashboard_widgets/desktop_dashboard.dart';
// import 'package:likeminds_admin/widgets/dashboard_widgets/mobile_dashboard.dart';
// import 'package:likeminds_admin/widgets/dashboard_widgets/mobile_dashboard_view.dart';
// import 'package:likeminds_admin/widgets/mobile_drawer.dart';

// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({super.key});

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   final scaffoldKey = GlobalKey<ScaffoldState>();
//   String _selectedRoute = '/dashboard';

//   final Map<String, Widget> _routes = {
//     '/dashboard': const MobileDashboardView(),
//     '/users': const UsersScreen(),
//     '/eros': const ErosScreen(),
//   };

//   // void _onMenuItemSelected(String route) {
//   //   setState(() {
//   //     _selectedRoute = route;
//   //   });
//   // }

//   void _onMenuItemSelected(String route) {
//     if (_selectedRoute == route) return;

//     setState(() {
//       _selectedRoute = route;
//     });

//     Navigator.pushNamed(context, route);
//   }

//   Widget _getScreen() {
//     return _routes[_selectedRoute] ??
//         Center(child: Text('Page not found: $_selectedRoute'));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: scaffoldKey,
//       endDrawer: MobileDrawer(
//         selectedRoute: _selectedRoute,
//         onMenuItemSelected: _onMenuItemSelected,
//       ),
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           if (constraints.maxWidth > 800) {
//             return const DesktopDashboard();
//           }

//           return Column(
//             children: [
//               MobileDashboard(
//                 onMenuTap: () => scaffoldKey.currentState?.openEndDrawer(),
//                 onLogoTap: () {},
//               ),
//               Expanded(child: _getScreen()),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:likeminds_admin/pages/eros_screen.dart';
// import 'package:likeminds_admin/pages/user_screen/users_screen.dart';

// import 'package:likeminds_admin/widgets/dashboard_widgets/desktop_dashboard.dart';
// import 'package:likeminds_admin/widgets/dashboard_widgets/mobile_dashboard.dart';
// import 'package:likeminds_admin/widgets/dashboard_widgets/mobile_dashboard_view.dart';
// import 'package:likeminds_admin/widgets/mobile_drawer.dart';

// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({super.key});

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   final scaffoldKey = GlobalKey<ScaffoldState>();
//   String _selectedRoute = '/dashboard';

//   void _onMenuItemSelected(String route) {
//     setState(() {
//       _selectedRoute = route;
//     });
//   }

//   Widget _getScreen() {
//     switch (_selectedRoute) {
//       case '/dashboard':
//         return const MobileDashboardView();
//       case '/users':
//         return const UsersScreen();
//       case '/eros':
//         return const ErosScreen();
//       default:
//         return Center(child: Text('Page not found: $_selectedRoute'));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: scaffoldKey,
//       endDrawer: MobileDrawer(
//         selectedRoute: _selectedRoute,
//         onMenuItemSelected: _onMenuItemSelected,
//       ),
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           if (constraints.maxWidth > 800) {
//             return const DesktopDashboard();
//           }

//           return Column(
//             children: [
//               MobileDashboard(
//                 onMenuTap: () => scaffoldKey.currentState?.openEndDrawer(),
//                 onLogoTap: () {},
//               ),
//               Expanded(child: _getScreen()),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
