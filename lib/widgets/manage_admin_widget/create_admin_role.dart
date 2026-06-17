import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/admin_models/create_admin_model.dart';
import 'package:likeminds_admin/widgets/manage_admin_widget/admin_role_table_list.dart';

class CreateAdminRole extends StatefulWidget {
  const CreateAdminRole({super.key});

  @override
  State<CreateAdminRole> createState() => _CreateAdminRoleState();
}

class _CreateAdminRoleState extends State<CreateAdminRole> {
  List<AllAdminRoleModel> adminRoles = [];

  @override
  void initState() {
    super.initState();
    loadRoles();
  }

  Future<void> loadRoles() async {
    final roles = await ApiClient.getAllAdminRoles();

    setState(() {
      adminRoles = roles;
    });

    print("Roles length: ${roles.length}");
  }

  final TextEditingController _adminName = TextEditingController();

  final TextEditingController _adminDes = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text(
            'This is the list all the available roles. You can also add a new role to the Organization.',
          ),

          SizedBox(
            width: 500,
            child: TextField(
              controller: _adminName,
              decoration: InputDecoration(
                hintText: 'Enter Admin Name',
                hintStyle: const TextStyle(
                  color: AppColors.likemindGrey,
                  fontSize: 16,
                ),
                border: OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            width: 500,
            child: TextField(
              controller: _adminDes,
              decoration: InputDecoration(
                hintText: 'Enter Description',
                hintStyle: const TextStyle(
                  color: AppColors.likemindGrey,
                  fontSize: 16,
                ),
                border: OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
            ),
          ),

          SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: () async {
              final modules = await ApiClient.getModules();

              final permissionId = modules
                  .expand((m) => m.permissions)
                  .firstWhere((p) => p.key == "dashboard.view")
                  .id;

              // final createdRole = await ApiClient.createAdminRole(
              //   name: adminName.trim(),
              //   description: adminDes.trim(),
              //   permissionsId: permissionId.trim(),
              // );
              final createdRole = await ApiClient.createAdminRole(
                name: _adminName.text.trim(),
                description: _adminDes.text.trim(),
                permissions: [permissionId.trim()],
              );
              print(permissionId);

              if (createdRole != null) {
                await ApiClient.saveRoleID(createdRole.id);
                context.go('/manage-admins/create-admin-role/create-admin');
                await loadRoles();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Role Creation Failed")),
                );
              }
            },
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Create Role'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.likemindPurple,
            ),
          ),

          SizedBox(height: 30),

          // Admin Roles Table
          AdminRoleTable(adminRoles: adminRoles),
        ],
      ),
    );
  }
}
