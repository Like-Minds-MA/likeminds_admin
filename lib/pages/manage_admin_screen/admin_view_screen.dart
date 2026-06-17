import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/admin_models/manage_admin_model.dart';
import 'package:likeminds_admin/widgets/manage_admin_widget/admin_filter_bar.dart';
import 'package:likeminds_admin/widgets/manage_admin_widget/admin_pagination_control.dart';
import 'package:likeminds_admin/widgets/manage_admin_widget/admin_table_list.dart';

class AdminViewScreen extends StatefulWidget {
  const AdminViewScreen({super.key});

  @override
  State<AdminViewScreen> createState() => _AdminViewScreenState();
}

class _AdminViewScreenState extends State<AdminViewScreen> {
  List<AdminUserModel> _admins = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAdmins();
  }

  Future<void> _loadAdmins() async {
    final response = await ApiClient.getAllAdmin();

    setState(() {
      _admins = response;
      _isLoading = false;
    });
  }

  // Filter logic
  List<AdminUserModel> get _filteredAdmins {
    return _admins.where((admin) {
      if (_selectedRole != null && _selectedRole != 'All') {
        if (admin.role.name.toLowerCase() != _selectedRole!.toLowerCase()) {
          return false;
        }
      }

      if (_selectedStatus != null && _selectedStatus != 'All') {
        if (admin.status.toLowerCase() != _selectedStatus!.toLowerCase()) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  String? _selectedDate;
  String? _selectedRole;
  String? _selectedStatus;

  int _currentPage = 2;
  int _itemsPerPage = 10;

  void _resetFilters() {
    setState(() {
      _selectedDate = null;
      _selectedRole = null;
      _selectedStatus = null;
    });
  }

  void _goToCreateAdmin() {
    context.go('/manage-admins/create-admin');
    //context.go('/manage-admins/create-admin-role/create-admin');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// FILTER
            AdminFilterBar(
              selectedDate: _selectedDate,
              selectedAccountType: _selectedRole,
              selectedAccountStatus: _selectedStatus,
              onResetFilter: _resetFilters,
              onDateChanged: (v) => setState(() => _selectedDate = v),
              onAccountTypeChanged: (v) => setState(() => _selectedRole = v),
              onAccountStatusChanged: (v) =>
                  setState(() => _selectedStatus = v),
            ),

            const SizedBox(height: 24),

            /// ACTION BUTTONS
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download, size: 18),
                  label: const Text('Export'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _goToCreateAdmin,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Create Admin'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.likemindPurple,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// ADMIN TABLE (REAL DATA)
            //const AdminTableList(),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : AdminTableList(admins: _filteredAdmins),

            const SizedBox(height: 24),

            /// PAGINATION (UI only for now)
            AdminPaginationControl(
              currentPage: _currentPage,
              totalPages: 1, // wire server pagination
              itemsPerPage: _itemsPerPage,
              onPageChanged: (page) {
                setState(() => _currentPage = page);
              },
              onItemsPerPageChanged: (items) {
                setState(() {
                  _itemsPerPage = items;
                  _currentPage = 1;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:likeminds_admin/constant/colors.dart';
// import 'package:likeminds_admin/models/users_data.dart';
// import 'package:likeminds_admin/models/users_model.dart';
// import 'package:likeminds_admin/widgets/users_screen_widget.dart/filter_bar.dart';
// import 'package:likeminds_admin/widgets/users_screen_widget.dart/pagination_control.dart';
// import 'package:likeminds_admin/widgets/users_screen_widget.dart/user_table.dart';

// class AdminViewScreen extends StatefulWidget {
//   const AdminViewScreen({super.key});

//   @override
//   State<AdminViewScreen> createState() => _UsersScreenState();
// }

// class _UsersScreenState extends State<AdminViewScreen> {
//   // Filter states
//   String? _selectedDate;
//   String? _selectedAdminRole;
//   String? _selectedAdminStatus;

//   // Pagination states
//   int _currentPage = 1;
//   int _itemsPerPage = 10;
//   final int _totalItems = 1500;

//   List<UserData> get _filteredUsers {
//     return allUsers.where((user) {
//       if (_selectedAdminRole != null && _selectedAdminRole != 'All') {
//         if (user.accountType.toLowerCase() !=
//             _selectedAdminRole!.toLowerCase()) {
//           return false;
//         }
//       }
//       if (_selectedAdminStatus != null && _selectedAdminStatus != 'All') {
//         if (user.status.displayName != _selectedAdminStatus) {
//           return false;
//         }
//       }
//       return true;
//     }).toList();
//   }

//   int get _totalPages => (_totalItems / _itemsPerPage).ceil();

//   void _resetFilters() {
//     setState(() {
//       _selectedDate = null;
//       _selectedAdminRole = null;
//       _selectedAdminStatus = null;
//     });
//   }

//   void _showCreateUserDialog() {
//     // Implement create user dialog
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Create New Admin'),
//         content: const Text('Admin creation form will be implemented here.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               context.go('/manage-admins/create-admin');
//               () => Navigator.pop(context);
//             },
//             child: const Text('Create'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _exportData() {
//     // Implement export functionality
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Export functionality coming soon')),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F7),
//       body: Row(
//         children: [
//           // Main Content
//           Expanded(
//             child: Column(
//               children: [
//                 Expanded(
//                   child: SingleChildScrollView(
//                     padding: const EdgeInsets.all(32),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Filter Bar
//                         FilterBar(
//                           selectedDate: _selectedDate,
//                           selectedAccountType: _selectedAdminRole,
//                           selectedAccountStatus: _selectedAdminStatus,
//                           onResetFilter: _resetFilters,
//                           onDateChanged: (value) {
//                             setState(() => _selectedDate = value);
//                           },
//                           onAccountTypeChanged: (value) {
//                             setState(() => _selectedAdminRole = value);
//                           },
//                           onAccountStatusChanged: (value) {
//                             setState(() => _selectedAdminStatus = value);
//                           },
//                         ),
//                         const SizedBox(height: 24),

//                         // Action Buttons
//                         Row(
//                           children: [
//                             OutlinedButton.icon(
//                               onPressed: _exportData,
//                               label: const Text('Export'),
//                               icon: const Icon(Icons.download, size: 18),
//                               style: OutlinedButton.styleFrom(
//                                 foregroundColor: Colors.grey.shade700,
//                                 side: BorderSide(color: Colors.grey.shade300),
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 20,
//                                   vertical: 16,
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             ElevatedButton.icon(
//                               onPressed: _showCreateUserDialog,
//                               icon: const Icon(Icons.add, size: 18),
//                               label: const Text('Create User'),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: AppColors.likemindPurple,
//                                 foregroundColor: AppColors.likemindWhite,
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 20,
//                                   vertical: 16,
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 elevation: 0,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 24),

//                         // User Table
//                         UserTable(users: _filteredUsers),
//                         const SizedBox(height: 24),

//                         // Pagination
//                         PaginationControls(
//                           currentPage: _currentPage,
//                           totalPages: _totalPages,
//                           itemsPerPage: _itemsPerPage,
//                           onPageChanged: (page) {
//                             setState(() => _currentPage = page);
//                           },
//                           onItemsPerPageChanged: (items) {
//                             setState(() {
//                               _itemsPerPage = items;
//                               _currentPage = 1;
//                             });
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
