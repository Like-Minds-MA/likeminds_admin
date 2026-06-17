import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/admin_models/create_admin_model.dart';
import 'package:likeminds_admin/widgets/manage_admin_widget/admin_avater_upload.dart';

class AdminCreationScreen extends StatefulWidget {
  const AdminCreationScreen({super.key});

  @override
  State<AdminCreationScreen> createState() => _AdminCreationScreenState();
}

class _AdminCreationScreenState extends State<AdminCreationScreen> {
  List<AllAdminRoleModel> roles = [];
  String? selectedRoleId;
  bool isLoadingRoles = true;
  String? empId;

  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  //final _codeController = TextEditingController();

  //String _avatarUrl = '';
  String? _avatarBase64;

  String? _emailError;
  String? _firstNameError;
  String? _lastNameError;
  String? _phoneError;
  String? _codeError;

  @override
  void initState() {
    super.initState();
    loadRoles();
  }

  Future<void> loadRoles() async {
    final result = await ApiClient.getAllAdminRoles();
    final employeeId = await ApiClient.generateEmployeeId();

    setState(() {
      roles = result;
      isLoadingRoles = false;
      empId = employeeId;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    //_codeController.dispose();
    super.dispose();
  }

  void _validateAndSubmit() {
    setState(() {
      _emailError = _emailController.text.isEmpty ? 'Email is required' : null;
      _firstNameError = _firstNameController.text.isEmpty
          ? 'First name is required'
          : null;
      _lastNameError = _lastNameController.text.isEmpty
          ? 'Last name is required'
          : null;
      _phoneError = _phoneController.text.isEmpty
          ? 'Phone number is required'
          : null;
      _codeError = empId.toString().isEmpty
          ? 'EmployeeID could not be generated'
          : null;
    });

    if (_emailError == null &&
        _firstNameError == null &&
        _lastNameError == null &&
        _phoneError == null &&
        _codeError == null) {
      _createAdmin();
    }
  }

  Future<void> _createAdmin() async {
    if (selectedRoleId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select a role"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    //final newRoleCreatedID = await ApiClient.getAllAdminRoles();
    //final newRoleID = newRoleCreatedID.first.id;

    //final currentAdmin = await AuthService.getAdmin();
    //final superAdminRoleId = currentAdmin?.role.id;
    //final superAdminRoleId = '';
    //print('this is the S_Admin ID. $selectedRoleId');

    // if (newRoleCreatedID == null || newRoleCreatedID.isEmpty) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text('Super admin ID not found'),
    //       backgroundColor: Colors.red,
    //     ),
    //   );
    //   return;
    // }
    // if (superAdminRoleId == null || superAdminRoleId.isEmpty) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text('Super admin ID not found'),
    //       backgroundColor: Colors.red,
    //     ),
    //   );
    //   return;
    // }
    final adminData = await ApiClient.createAdmin(
      email: _emailController.text,
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      //avatarUrl: _avatarBase64 ?? '',
      avatarUrl: 'https://picsum.photos/seed/admin/100/100',
      phoneNumber: _phoneController.text,
      //code: _codeController.text,
      code: empId.toString(),
      //roleId: superAdminId,
      //roleId: superAdminRoleId,
      roleId: selectedRoleId!,
    );

    if (adminData != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(apiMessage), backgroundColor: Colors.green),
      );
      //ApiClient.getAllAdmin();
      context.go('/dashboard');
      _resetForm();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(apiMessage), backgroundColor: Colors.red),
      );
    }
    _resetForm();
  }

  void _resetForm() {
    setState(() {
      _emailController.clear();
      _firstNameController.clear();
      _lastNameController.clear();
      _phoneController.clear();
      //_codeController.clear();
      //_avatarBase64 = '';
      _emailError = null;
      _firstNameError = null;
      _lastNameError = null;
      _phoneError = null;
      _codeError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Create Admin',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 32),
                          //Text('Select Role'),
                          SizedBox(width: 200, child: _roleDropDown()),

                          const SizedBox(height: 32),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 1, child: _buildLeftColumn()),
                              const SizedBox(width: 32),
                              Expanded(flex: 1, child: _buildRightColumn()),
                            ],
                          ),

                          const SizedBox(height: 32),
                          Row(
                            children: [
                              OutlinedButton(
                                onPressed: _resetForm,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.grey.shade700,
                                  side: BorderSide(color: Colors.grey.shade300),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 32,
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              ElevatedButton(
                                onPressed: _validateAndSubmit,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF4A148C),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 32,
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Create Admin',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeftColumn() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Personal Information',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          AdminFormField(
            label: 'Email',
            hint: 'Enter email address',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icon(
              Icons.email,
              color: Colors.grey.shade600,
              size: 20,
            ),
            errorText: _emailError,
          ),
          const SizedBox(height: 16),
          AdminFormField(
            label: 'First Name',
            hint: 'Enter first name',
            controller: _firstNameController,
            errorText: _firstNameError,
          ),
          const SizedBox(height: 16),
          AdminFormField(
            label: 'Last Name',
            hint: 'Enter last name',
            controller: _lastNameController,
            errorText: _lastNameError,
          ),
          const SizedBox(height: 16),
          AdminFormField(
            label: 'Phone Number',
            hint: 'Enter phone number',
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            prefixIcon: Icon(
              Icons.phone,
              color: Colors.grey.shade600,
              size: 20,
            ),
            errorText: _phoneError,
          ),
        ],
      ),
    );
  }

  Widget _buildRightColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Additional Information',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
              AdminAvatarUpload(
                onImageSelected: (base64) {
                  _avatarBase64 = base64;
                },
              ),
              const SizedBox(height: 24),
              //EmployeeId
              Text(
                'Admin ID',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                decoration: InputDecoration(
                  hintText: '$empId',
                  errorText: _codeError,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: Color(0xFF4A148C),
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.red, width: 1),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.red, width: 2),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
              // AdminFormField(
              //   label: 'Code',
              //   //hint: 'Enter admin code',
              //   hint: '$empId',
              //   controller: empId,
              //   prefixIcon: Icon(
              //     Icons.code,
              //     color: Colors.grey.shade600,
              //     size: 20,
              //   ),
              //   errorText: _codeError,
              // ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _roleDropDown() {
    return DropdownButtonFormField<String>(
      value: selectedRoleId,
      hint: const Text("Select Role"),
      items: roles.map((role) {
        return DropdownMenuItem(value: role.id, child: Text(role.name));
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedRoleId = value;
        });
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    );
  }
}

// ADMIN FORM FIELD
class AdminFormField extends StatelessWidget {
  final String label;
  final String? hint;
  final String? errorText;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final String? Function(String?)? validator;

  const AdminFormField({
    super.key,
    required this.label,
    this.hint,
    this.errorText,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.onSubmitted,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          onChanged: onChanged,
          onFieldSubmitted: onSubmitted,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            errorText: errorText,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF4A148C), width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }
}
