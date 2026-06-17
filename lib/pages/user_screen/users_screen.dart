import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/users_data.dart';
import 'package:likeminds_admin/models/users_model.dart';
import 'package:likeminds_admin/widgets/users_screen_widget.dart/filter_bar.dart';
import 'package:likeminds_admin/widgets/users_screen_widget.dart/pagination_control.dart';
import 'package:likeminds_admin/widgets/users_screen_widget.dart/user_table.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  // Filter states
  String? _selectedDate;
  String? _selectedAccountType;
  String? _selectedAccountStatus;

  // Pagination states
  int _currentPage = 1;
  int _itemsPerPage = 10;
  final int _totalItems = 1500;

  List<UserData> get _filteredUsers {
    return allUsers.where((user) {
      if (_selectedAccountType != null && _selectedAccountType != 'All') {
        if (user.accountType.toLowerCase() !=
            _selectedAccountType!.toLowerCase()) {
          return false;
        }
      }
      if (_selectedAccountStatus != null && _selectedAccountStatus != 'All') {
        if (user.status.displayName != _selectedAccountStatus) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  int get _totalPages => (_totalItems / _itemsPerPage).ceil();

  void _resetFilters() {
    setState(() {
      _selectedDate = null;
      _selectedAccountType = null;
      _selectedAccountStatus = null;
    });
  }

  void _showCreateUserDialog() {
    // Implement create user dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create New User'),
        content: const Text('User creation form will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  void _exportData() {
    // Implement export functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Export functionality coming soon')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: Row(
        children: [
          // Main Content
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Filter Bar
                        FilterBar(
                          selectedDate: _selectedDate,
                          selectedAccountType: _selectedAccountType,
                          selectedAccountStatus: _selectedAccountStatus,
                          onResetFilter: _resetFilters,
                          onDateChanged: (value) {
                            setState(() => _selectedDate = value);
                          },
                          onAccountTypeChanged: (value) {
                            setState(() => _selectedAccountType = value);
                          },
                          onAccountStatusChanged: (value) {
                            setState(() => _selectedAccountStatus = value);
                          },
                        ),
                        const SizedBox(height: 24),

                        // Action Buttons
                        Row(
                          children: [
                            OutlinedButton.icon(
                              onPressed: _exportData,
                              label: const Text('Export'),
                              icon: const Icon(Icons.download, size: 18),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.grey.shade700,
                                side: BorderSide(color: Colors.grey.shade300),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton.icon(
                              onPressed: _showCreateUserDialog,
                              icon: const Icon(Icons.add, size: 18),
                              label: const Text('Create User'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.likemindPurple,
                                foregroundColor: AppColors.likemindWhite,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // User Table
                        UserTable(users: _filteredUsers),
                        const SizedBox(height: 24),

                        // Pagination
                        PaginationControls(
                          currentPage: _currentPage,
                          totalPages: _totalPages,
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
