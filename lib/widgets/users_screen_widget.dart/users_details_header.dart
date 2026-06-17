import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/users_model.dart';

class UsersDetailsHeader extends StatefulWidget {
  final UserData userData;

  const UsersDetailsHeader({super.key, required this.userData});

  @override
  State<UsersDetailsHeader> createState() => _UsersDetailsHeaderState();
}

class _UsersDetailsHeaderState extends State<UsersDetailsHeader> {
  int notificationCount = 4;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 58.0, top: 30.0, right: 58.0),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ' ${widget.userData.name}',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
              ),
              Row(
                children: [
                  Text(' Users  '),
                  Icon(Icons.arrow_forward_ios, size: 14),
                  Text('  ${widget.userData.name}'),
                ],
              ),
            ],
          ),
          Spacer(),
          Card(
            color: Colors.grey.shade100,
            elevation: 0.5,
            child: SizedBox(
              height: 50,
              width: 50,
              child: Center(
                child: Stack(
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
                          child: Text(
                            '$notificationCount',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 24),
          Card(
            elevation: 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(12),
                border: BoxBorder.all(
                  width: 0.5,
                  color: AppColors.likemindGrey,
                ),
              ),
              //width: 180,
              height: 50,
              child: Padding(
                padding: const EdgeInsets.only(left: 5.0),
                child: Row(
                  children: [
                    Column(
                      children: [
                        SizedBox(
                          height: 40,
                          width: 40,
                          child: Image.asset('logo_launch_icon.png'),
                        ),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Row(
                          children: [
                            Text('Esevoka'),
                            Icon(Icons.keyboard_arrow_down_sharp),
                          ],
                        ),
                        Row(
                          children: [
                            Text('Admin 1', style: TextStyle(fontSize: 10)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
