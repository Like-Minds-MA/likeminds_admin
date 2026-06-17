import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:likeminds_admin/constant/api/login_api.dart';
import 'package:likeminds_admin/constant/colors.dart';

class DesktopHeaderDashuser extends StatelessWidget {
  const DesktopHeaderDashuser({super.key});

  @override
  Widget build(BuildContext context) {
    int notificationCount = 4;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FutureBuilder(
            future: AuthService.getAdmin(),
            builder: (context, snapshot) {
              final roleName = snapshot.hasData
                  ? snapshot.data!.role.name
                  : 'Admin'; // fallback while loading

              return GestureDetector(
                onTap: () async {
                  await AuthService.logout();
                  final token = await AuthService.getToken();
                  print("TOKEN AFTER LOGOUT: $token");

                  if (context.mounted) {
                    context.go('/login');
                  }
                },
                child: Text(
                  roleName,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade700,
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 24),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {},
                color: Colors.grey.shade700,
              ),
              if (notificationCount > 0)
                Positioned(
                  right: 4,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '$notificationCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
