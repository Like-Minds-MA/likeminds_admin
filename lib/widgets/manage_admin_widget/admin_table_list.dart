import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/admin_models/manage_admin_model.dart';

class AdminTableList extends StatefulWidget {
  final List<AdminUserModel> admins;

  const AdminTableList({super.key, required this.admins});

  @override
  State<AdminTableList> createState() => _AdminTableListState();
}

class _AdminTableListState extends State<AdminTableList> {
  String? selectedRoleId;
  String? hoveredRoleId;

  @override
  Widget build(BuildContext context) {
    if (widget.admins.isEmpty) {
      return const Center(child: Text("No admin users found"));
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 0.2, color: AppColors.likemindBlack),
      ),
      child: Column(
        children: [
          _buildTableHeader(),
          const Divider(height: 1),

          /// render each admin row
          ...widget.admins.map((admin) {
            return Column(
              children: [_buildAdminRow(admin), const Divider(height: 1)],
            );
          }),
        ],
      ),
    );
  }

  // TABLE HEADER
  Widget _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: const [
          _HeaderCell('ID', flex: 1),
          _HeaderCell('NAME', flex: 2),
          _HeaderCell('EMAIL', flex: 3),
          _HeaderCell('DATE', flex: 2),
          _HeaderCell('ROLE', flex: 2),
          _HeaderCell('STATUS', flex: 2),
        ],
      ),
    );
  }

  //ADMIN ROW
  Widget _buildAdminRow(AdminUserModel admin) {
    final isSelected = selectedRoleId == admin.id;
    final isHovered = hoveredRoleId == admin.id;
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          hoveredRoleId = admin.id;
        });
      },
      onExit: (_) {
        setState(() {
          hoveredRoleId = null;
        });
      },
      child: GestureDetector(
        onTap: () async {
          setState(() {
            selectedRoleId = admin.id;
          });

          //final selectedAdminWithID = await ApiClient.getAdminWithID(admin.id);
          final selectedAdminWithID = await ApiClient.resendAdminSetupEmail(
            admin.id,
          );
          if (selectedAdminWithID != null) {
            print('Selected Admin: ${selectedAdminWithID.id}');
            context.go('/manage-admins/resend-setup-email');
          } else {
            print('Admin not found or parsing failed');
          }

          print("Selected Admin ID: ${admin.id}");
        },

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          color: isSelected
              ? Colors.purple.withOpacity(0.15)
              : isHovered
              ? Colors.grey.withOpacity(0.05)
              : Colors.transparent,
          //padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Row(
            children: [
              _dataCell(admin.code, flex: 1),
              _dataCell(admin.fullName, flex: 2),
              _dataCell(admin.email, flex: 3),
              _dataCell(formatDate(admin.createdAt), flex: 2),
              _dataCell(admin.role.name, flex: 2),
              _statusCell(admin.status, flex: 2),
            ],
          ),
        ),
      ),
    );
  }

  //HELPERS
  Widget _dataCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        style: TextStyle(fontSize: 14, color: Colors.grey.shade800),
      ),
    );
  }

  Widget _statusCell(String status, {int flex = 1}) {
    final isActive = status.toLowerCase() == "active";

    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? Colors.green.shade100 : Colors.red.shade100,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          status,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.green : Colors.red,
          ),
        ),
      ),
    );
  }
}

// REUSABLE HEADER CELL

class _HeaderCell extends StatelessWidget {
  final String title;
  final int flex;

  const _HeaderCell(this.title, {required this.flex});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:likeminds_admin/constant/api/api_client.dart';
// import 'package:likeminds_admin/constant/colors.dart';
// import 'package:likeminds_admin/models/admin_models/manage_admin_model.dart';

// class AdminTableList extends StatefulWidget {
//   const AdminTableList({super.key});

//   @override
//   State<AdminTableList> createState() => _AdminTableListState();
// }

// class _AdminTableListState extends State<AdminTableList> {
//   bool isLoading = true;
//   List<AdminUserModel> admins = [];

//   @override
//   void initState() {
//     super.initState();
//     loadAllAdmins();
//   }

//   Future<void> loadAllAdmins() async {
//     try {
//       final response = await ApiClient.getAllAdmin();

//       setState(() {
//         admins = response;
//         isLoading = false;
//       });
//     } catch (e) {
//       debugPrint("Admin load error: $e");
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     if (admins.isEmpty) {
//       //print('THIS NA THE ADMIN $admins');
//       return const Center(child: Text("No admin users found"));
//     }

//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(width: 0.2, color: AppColors.likemindBlack),
//       ),
//       child: Column(
//         children: [
//           _buildTableHeader(),
//           const Divider(height: 1),

//           /// render each admin row
//           ...admins.map((admin) {
//             return Column(
//               children: [_buildAdminRow(admin), const Divider(height: 1)],
//             );
//           }),
//         ],
//       ),
//     );
//   }

//   // TABLE HEADER
//   Widget _buildTableHeader() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//       child: Row(
//         children: const [
//           _HeaderCell('ID', flex: 1),
//           _HeaderCell('NAME', flex: 2),
//           _HeaderCell('EMAIL', flex: 3),
//           _HeaderCell('DATE', flex: 2),
//           _HeaderCell('ROLE', flex: 2),
//           _HeaderCell('STATUS', flex: 2),
//         ],
//       ),
//     );
//   }

//   //ADMIN ROW
//   Widget _buildAdminRow(AdminUserModel admin) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
//       child: Row(
//         children: [
//           _dataCell(admin.code, flex: 1),
//           _dataCell(admin.fullName, flex: 2),
//           _dataCell(admin.email, flex: 3),
//           _dataCell(formatDate(admin.createdAt), flex: 2),
//           _dataCell(admin.role.name, flex: 2),
//           _statusCell(admin.status, flex: 2),
//         ],
//       ),
//     );
//   }

//   //HELPERS

//   Widget _dataCell(String text, {int flex = 1}) {
//     return Expanded(
//       flex: flex,
//       child: Text(
//         text,
//         style: TextStyle(fontSize: 14, color: Colors.grey.shade800),
//       ),
//     );
//   }

//   Widget _statusCell(String status, {int flex = 1}) {
//     final isActive = status.toLowerCase() == "active";

//     return Expanded(
//       flex: flex,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(
//           color: isActive ? Colors.green.shade100 : Colors.red.shade100,
//           borderRadius: BorderRadius.circular(6),
//         ),
//         child: Text(
//           status,
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w600,
//             color: isActive ? Colors.green : Colors.red,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // REUSABLE HEADER CELL

// class _HeaderCell extends StatelessWidget {
//   final String title;
//   final int flex;

//   const _HeaderCell(this.title, {required this.flex});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       flex: flex,
//       child: Text(
//         title,
//         style: TextStyle(
//           fontSize: 12,
//           fontWeight: FontWeight.w600,
//           color: Colors.grey.shade700,
//           letterSpacing: 0.5,
//         ),
//       ),
//     );
//   }
// }
