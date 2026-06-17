import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/user_profile.dart';
import 'package:likeminds_admin/models/users_model.dart';
import 'package:likeminds_admin/pages/user_screen/payment_tab/payment_details.dart';
import 'package:likeminds_admin/pages/user_screen/profile_tab/user_profile_details.dart';
import 'package:likeminds_admin/widgets/users_screen_widget.dart/profile_content_views.dart';

class UserDetails extends StatefulWidget {
  final UserData userData;
  const UserDetails({super.key, required this.userData});

  @override
  State<UserDetails> createState() => _UserDetailsState();
}

class _UserDetailsState extends State<UserDetails> {
  int _selectedIndex = 0;

  final UserProfile _user = const UserProfile(
    name: 'Christine Brooks',
    email: 'christine.brooks@example.com',
    phone: '+1 (555) 123-4567',
    location: 'San Francisco, CA',
    joinDate: 'June 15, 2023',
    lastActive: '2 hours ago',
    profileImage: 'https://picsum.photos/seed/christine/200/200',
    isVerified: true,
    isPremium: true,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.likemindWhite,
      body: ListView(
        children: [
          Column(
            children: [
              //UsersDetailsHeader(userData: widget.userData),
              //const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Card(
                  color: Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        // Selected User
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Profile Image
                            Image.asset(
                              //scale: 20,
                              'logo_launch_icon.png',
                              height: 100,
                              width: 100,
                              //fit: BoxFit.cover,
                            ),

                            const SizedBox(width: 20),

                            // User Info
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.userData.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Row(
                                  children: [
                                    Image.asset('idcard.png', scale: 3),
                                    const SizedBox(width: 10),
                                    const Text(
                                      'Unverified',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 8),

                                Row(
                                  children: [
                                    Image.asset('wallet.png', scale: 4),
                                    const SizedBox(width: 10),
                                    const Text(
                                      'Basic Account',
                                      style: TextStyle(color: Colors.blue),
                                    ),
                                    SizedBox(width: 690),
                                    //const Spacer(),
                                    ElevatedButton.icon(
                                      onPressed: () {},
                                      icon: const Icon(Icons.edit, size: 18),
                                      label: const Text('Edit Profile'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            AppColors.likemindPurple,
                                        foregroundColor:
                                            AppColors.likemindWhite,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 16,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        elevation: 0,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 30),
                              ],
                            ),
                          ],
                        ),

                        // Grey Line
                        Container(
                          color: Colors.grey.shade200,
                          height: 1,
                          width: double.infinity,
                        ),
                        const SizedBox(height: 30),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildUserMenu(),
                            const SizedBox(width: 24),

                            Expanded(
                              child: IndexedStack(
                                index: _selectedIndex,
                                children: [
                                  UserProfileDetails(userData: widget.userData),
                                  UserPaymentDetails(users: [widget.userData]),
                                  //ProfileView(user: _user),
                                  //const PaymentView(),
                                  const RoseSentView(),
                                  const ReportsBlockedView(),
                                ],
                              ),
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
        ],
      ),
    );
  }

  Widget _buildUserMenu() {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _menuItem(0, Icons.person_outline, 'Profile'),
          _menuItem(1, Icons.payment_outlined, 'Payments'),
          _menuItem(2, Icons.favorite_border, 'Roses Sent'),
          _menuItem(3, Icons.block_outlined, 'Reports / Blocked'),
        ],
      ),
    );
  }

  Widget _menuItem(int index, IconData icon, String label) {
    final bool isSelected = _selectedIndex == index;

    return ListTile(
      leading: Icon(icon, color: isSelected ? Colors.white : Colors.grey),
      title: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      tileColor: isSelected ? Colors.deepPurple : Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
    );
  }
}
