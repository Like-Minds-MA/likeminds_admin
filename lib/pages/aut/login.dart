import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/api/login_api.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/pages/aut/forget_password.dart';
import 'package:go_router/go_router.dart';
import 'package:likeminds_admin/pages/aut/otp_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false;
  bool rememberMe = false;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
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
              padding: const EdgeInsets.only(left: 18.0, right: 18.0),
              child: Column(
                children: [
                  const SizedBox(height: 37),
                  Image.asset(
                    'assets/logo_launch_icon.png',
                    width: 71,
                    height: 26,
                  ),
                  const SizedBox(height: 38),
                  Text(
                    'You are welcome!',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 42),
                  Text('Please Login'),
                  const SizedBox(height: 12),

                  // Email field
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.deepPurple, width: 1),
                    ),
                    child: TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'Enter Email',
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
                  const SizedBox(height: 15),

                  // Password
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.deepPurple, width: 1),
                    ),
                    child: TextField(
                      controller: passwordController,
                      obscureText: !isPasswordVisible,
                      textInputAction: TextInputAction.send,
                      enableSuggestions: false,
                      autocorrect: false,
                      decoration: InputDecoration(
                        hintText: 'Enter Password',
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
                            isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: AppColors.likemindPurple,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () async {
                                setState(() {
                                  isLoading = true;
                                });

                                final admin = await AuthService.login(
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                );

                                otpEmail = emailController.text;

                                // final statusCode = admin?.status;
                                // print(statusCode);

                                setState(() {
                                  isLoading = false;
                                });

                                if (!context.mounted) return;

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(admin.message),
                                    backgroundColor: admin.success
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                );

                                /// GO TO OTP
                                if (admin.requires2FA == true) {
                                  print(admin.requires2FA);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Otpscreen(),
                                    ),
                                  );
                                  //context.go('/users/profile');
                                  return;
                                }

                                /// NORMAL LOGIN
                                if (admin.success) {
                                  context.go('/dashboard');
                                }

                                // if (admin != null) {
                                //   context.go('/dashboard');
                                //   ScaffoldMessenger.of(context).showSnackBar(
                                //     SnackBar(
                                //       backgroundColor: Colors.green,
                                //       content: Text(
                                //         "Admin authenticated successfully. Welcome back 👋!",
                                //       ),
                                //     ),
                                //   );
                                // } else {
                                //   ScaffoldMessenger.of(context).showSnackBar(
                                //     SnackBar(
                                //       backgroundColor: Colors.red,
                                //       content: Text(
                                //         "Invalid email or password.",
                                //       ),
                                //     ),
                                //   );
                                // }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.likemindPurple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                          elevation: 0,
                        ),
                        child: isLoading
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppColors.likemindWhite,
                                  ),
                                ),
                              )
                            : const Text(
                                'Login',
                                style: TextStyle(
                                  color: AppColors.likemindWhite,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      // Toggle switch
                      Switch(
                        value: rememberMe,
                        activeThumbColor: AppColors.likemindPurple,
                        onChanged: (value) {
                          setState(() {
                            rememberMe = value;
                          });
                        },
                      ),

                      Text('Remember me'),
                    ],
                  ),
                  const SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Forget Password?'),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ResetPassword(),
                            ),
                          );
                        },
                        child: Text(
                          ' Reset Password?',
                          style: TextStyle(
                            color: AppColors.likemindPurple,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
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
