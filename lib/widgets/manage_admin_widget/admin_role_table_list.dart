import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/models/admin_models/create_admin_model.dart';

class AdminRoleTable extends StatefulWidget {
  final List<AllAdminRoleModel> adminRoles;

  const AdminRoleTable({super.key, required this.adminRoles});

  @override
  State<AdminRoleTable> createState() => _AdminRoleTableState();
}

class _AdminRoleTableState extends State<AdminRoleTable> {
  String? selectedRoleId;
  String? hoveredRoleId;

  @override
  Widget build(BuildContext context) {
    //print("Roles length: ${widget.adminRoles.length}");
    return Container(
      margin: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          _buildHeader(),

          const Divider(height: 1),

          ListView.builder(
            shrinkWrap: true,
            itemCount: widget.adminRoles.length,
            itemBuilder: (context, index) {
              final role = widget.adminRoles[index];
              return _buildRow(role);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      child: Row(
        children: const [
          Expanded(
            flex: 2,
            child: Text(
              "Role Name",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              "Description",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "Actions",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(AllAdminRoleModel role) {
    final isSelected = selectedRoleId == role.id;
    final isHovered = hoveredRoleId == role.id;

    return MouseRegion(
      onEnter: (_) {
        setState(() {
          hoveredRoleId = role.id;
        });
      },
      onExit: (_) {
        setState(() {
          hoveredRoleId = null;
        });
      },
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedRoleId = role.id;
          });

          print("Selected Role ID: ${role.id}");
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          color: isSelected
              ? Colors.purple.withOpacity(0.15)
              : isHovered
              ? Colors.grey.withOpacity(0.05)
              : Colors.transparent,
          child: Row(
            children: [
              Expanded(flex: 2, child: Text(role.name)),

              Expanded(flex: 3, child: Text(role.description)),

              Expanded(
                flex: 1,
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, size: 18),
                      color: Colors.blue,
                      onPressed: () {
                        print("Edit role: ${role.id}");
                      },
                    ),

                    IconButton(
                      icon: const Icon(Icons.delete, size: 18),
                      color: Colors.red,
                      onPressed: () async {
                        print("Delete role: ${role.id}");
                        final success = await ApiClient.deleteAdminRole(
                          role.id,
                        );

                        if (success) {
                          print("Deleted role: ${role.id}");
                        } else {
                          print("Delete failed");
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
