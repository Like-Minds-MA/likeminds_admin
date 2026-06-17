import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/colors.dart';

class MobileDashboard extends StatelessWidget {
  const MobileDashboard({super.key, this.onLogoTap, this.onMenuTap});
  final VoidCallback? onMenuTap;
  final VoidCallback? onLogoTap;
  final int notificationCount = 4;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundColor,
      height: 80,
      child: Padding(
        padding: const EdgeInsets.only(left: 30.0, right: 30),
        child: Row(
          children: [
            SiteLogo(onTap: onLogoTap),
            Spacer(),
            Text(
              'Admin',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(width: 24),
            // Notification counter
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
            const SizedBox(width: 24),
            IconButton(onPressed: onMenuTap, icon: Icon(Icons.menu)),
          ],
        ),
      ),
    );
  }
}

class SiteLogo extends StatelessWidget {
  const SiteLogo({super.key, this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Image.asset('assets/logo_launch_icon.png', scale: 30),
    );
  }
}
