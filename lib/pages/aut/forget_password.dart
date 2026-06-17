import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/constant/colors.dart';

final TextEditingController emailController = TextEditingController();

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  @override
  Widget build(BuildContext context) {
    //    final TextEditingController emailController = TextEditingController();
    bool _isLoading = false;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Card(
          elevation: 7,
          child: Container(
            width: 400,
            height: 580,
            decoration: BoxDecoration(
              color: AppColors.likemindWhite,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 38.0, right: 38.0),
              child: Column(
                children: [
                  const SizedBox(height: 37),
                  Image.asset(
                    'assets/logo_launch_icon.png',
                    width: 71,
                    height: 26,
                  ),
                  const SizedBox(height: 60),
                  Text(
                    'Reset Password',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 42),
                  Text(
                    textAlign: TextAlign.center,
                    'Please enter the email address attached to your account',
                  ),
                  const SizedBox(height: 12),

                  // Email Field
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.deepPurple, width: 1),
                    ),
                    child: TextField(
                      controller: emailController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        hintStyle: TextStyle(
                          color: AppColors.likemindGrey,
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Reset Password Button
                  SizedBox(
                    width: 150,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isLoading
                          ? null
                          : () async {
                              final forgotEmail = emailController.text.trim();

                              if (forgotEmail.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Email is required"),
                                  ),
                                );
                                return;
                              }

                              setState(() => _isLoading = true);

                              final success = await ApiClient.forgetPassword(
                                email: forgotEmail,
                              );

                              if (!mounted) return;

                              setState(() => _isLoading = false);

                              if (success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Reset link sent to your email",
                                    ),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const EmailOTPScreen(),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Failed to send reset link"),
                                  ),
                                );
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.likemindPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        ' Submit ',
                        style: TextStyle(
                          color: AppColors.likemindWhite,
                          fontSize: 18,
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
      ),
    );
  }
}

// Email + OTP Screen

class EmailOTPScreen extends StatefulWidget {
  const EmailOTPScreen({super.key});

  @override
  State<EmailOTPScreen> createState() => _EmailOTPScreenState();
}

class _EmailOTPScreenState extends State<EmailOTPScreen> {
  @override
  Widget build(BuildContext context) {
    //final TextEditingController emailController = TextEditingController();
    final TextEditingController otpController = TextEditingController();
    final String forgotEmail = emailController.text;
    bool isPasswordVisible = false;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Card(
          elevation: 7,
          child: Container(
            width: 400,
            height: 580,
            decoration: BoxDecoration(
              color: AppColors.likemindWhite,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 38.0, right: 38.0),
              child: Column(
                children: [
                  const SizedBox(height: 37),
                  Image.asset(
                    'assets/logo_launch_icon.png',
                    width: 71,
                    height: 26,
                  ),
                  const SizedBox(height: 60),
                  Text(
                    'Enter New Password',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 42),

                  Text(
                    textAlign: TextAlign.center,
                    'If an account with this email $forgotEmail exists, a password reset link has been sent.',
                  ),
                  const SizedBox(height: 12),

                  // Password Field
                  //Text(emailController.text),
                  const SizedBox(height: 20),

                  // New Password Field
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.deepPurple, width: 1),
                    ),
                    child: TextField(
                      controller: otpController,
                      obscureText: !isPasswordVisible,
                      decoration: InputDecoration(
                        hintText: '01234',
                        hintStyle: const TextStyle(
                          color: AppColors.likemindGrey,
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                          icon: Icon(
                            Icons.visibility_off_outlined,
                            color: AppColors.likemindPurple,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Reset Password Button
                  SizedBox(
                    width: 250,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const NewPassword(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.likemindPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        ' Reset Password ',
                        style: TextStyle(
                          color: AppColors.likemindWhite,
                          fontSize: 18,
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
      ),
    );
  }
}

// New Password

class NewPassword extends StatefulWidget {
  const NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  @override
  Widget build(BuildContext context) {
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();
    bool isPasswordVisible = false;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Card(
          elevation: 7,
          child: Container(
            width: 400,
            height: 580,
            decoration: BoxDecoration(
              color: AppColors.likemindWhite,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 38.0, right: 38.0),
              child: Column(
                children: [
                  const SizedBox(height: 37),
                  Image.asset(
                    'assets/logo_launch_icon.png',
                    width: 71,
                    height: 26,
                  ),
                  const SizedBox(height: 60),
                  Text(
                    'Enter New Password',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 42),
                  Text(
                    textAlign: TextAlign.center,
                    'Enter a new password different from previously used passwords.',
                  ),
                  const SizedBox(height: 12),

                  // Password Field
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.deepPurple, width: 1),
                    ),
                    child: TextField(
                      controller: passwordController,
                      obscureText: !isPasswordVisible,
                      decoration: InputDecoration(
                        hintStyle: const TextStyle(
                          color: AppColors.likemindGrey,
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                          icon: Icon(
                            Icons.visibility_off_outlined,
                            color: AppColors.likemindPurple,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // New Password Field
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.deepPurple, width: 1),
                    ),
                    child: TextField(
                      controller: newPasswordController,
                      obscureText: !isPasswordVisible,
                      decoration: InputDecoration(
                        hintStyle: const TextStyle(
                          color: AppColors.likemindGrey,
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                          icon: Icon(
                            Icons.visibility_off_outlined,
                            color: AppColors.likemindPurple,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Reset Password Button
                  SizedBox(
                    width: 250,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) => const HobbiesScreen(),
                        //   ),
                        // );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.likemindPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        ' Reset Password ',
                        style: TextStyle(
                          color: AppColors.likemindWhite,
                          fontSize: 18,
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
      ),
    );
  }
}
