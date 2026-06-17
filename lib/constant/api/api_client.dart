import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:likeminds_admin/constant/api/login_api.dart';
import 'package:likeminds_admin/constant/colors.dart';
import 'package:likeminds_admin/models/admin_models/admin_info_model.dart';
import 'package:likeminds_admin/models/admin_models/create_admin_model.dart';
import 'package:likeminds_admin/models/admin_models/manage_admin_model.dart';
import 'package:likeminds_admin/models/settings_model.dart';
import 'package:likeminds_admin/models/sidebar_module_model/permission_module_model.dart';

class ApiClient {
  // static const _storage = FlutterSecureStorage();
  // static const _userIDKey = 'id';

  static const _storage = FlutterSecureStorage();
  static const _RoleIdKey = "id";

  static const baseUrl = "https://api.staging.likeminds.xorto.app";

  static Future<http.Response> get(String endpoint) async {
    final token = await AuthService.getToken();
    print(token);

    return http.get(
      Uri.parse("$baseUrl$endpoint"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
  }

  static Future<http.Response> post(
    String endpoint, {
    required String body,
  }) async {
    final token = await AuthService.getToken();

    return http.post(
      Uri.parse("$baseUrl$endpoint"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: body,
    );
  }

  static Future<http.Response> delete(String endpoint) async {
    final token = await AuthService.getToken();

    return http.delete(
      Uri.parse("$baseUrl$endpoint"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
  }

  static Future<http.Response> patch(
    String endpoint, {
    required String body,
  }) async {
    final token = await AuthService.getToken();

    return http.patch(
      Uri.parse("$baseUrl$endpoint"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: body,
    );
  }

  static Future<bool> validateSetupLink({
    required String uid,
    required String token,
  }) async {
    try {
      final response = await get(
        '/v1/admin/auth/password/setup/validate?uid=$uid&token=$token',
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // otp
  static Future<MessageTrapper> otpLogIn({
    required String email,
    required String otpCode,
  }) async {
    try {
      final body = jsonEncode({'email': email, 'otpCode': otpCode});

      final response = await post('/v1/admin/auth/otp/verify', body: body);

      final res = jsonDecode(response.body);
      final message = res["message"] ?? "Something went wrong";

      final token = res["data"]?["accessToken"];
      await AuthService.saveToken(token);

      print(response.body);

      if (response.statusCode == 200) {
        return MessageTrapper(success: true, message: message);
      } else {
        debugPrint(response.body);
        return MessageTrapper(success: false, message: message);
      }
    } catch (e) {
      debugPrint('Forget password error: $e');
      return MessageTrapper(success: false, message: e.toString());
    }
  }

  // forget password
  static Future<bool> forgetPassword({required String email}) async {
    try {
      final body = jsonEncode({'email': email});

      final response = await post('/v1/admin/auth/password/forgot', body: body);
      print(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        debugPrint(response.body);
        return false;
      }
    } catch (e) {
      debugPrint('Forget password error: $e');
      return false;
    }
  }

  static Future<AdminModel> fetchCurrentAdmin() async {
    final response = await get('/v1/admin/auth/me');

    if (response.statusCode == 401) {
      await AuthService.logout();
      throw Exception("Session expired");
    }

    final data = jsonDecode(response.body);
    return AdminModel.fromJson(data["data"]);
  }

  static Future<List<PermissionModuleModel>> getModules() async {
    final response = await get('/v1/admin/permissions/modules');
    //final response = await get('/v1/admin/users');

    //print("RAW RESPONSE BODY: ${response.body}");

    if (response.statusCode != 200) return [];

    final body = jsonDecode(response.body);

    final data = body["data"];

    //final permissionId = data?["id"];

    //await savePermissionId(permissionId);
    //print('This is the permission ID $permissionId');

    if (data == null || data is! List) {
      //print("API returned null or invalid data");
      return [];
    }

    return data
        .map<PermissionModuleModel>((e) => PermissionModuleModel.fromJson(e))
        .toList();
  }

  // create new admin role
  static Future<CreateAdminRoleModel?> createAdminRole({
    required String name,
    required String description,
    required List<String> permissions,
  }) async {
    try {
      final body = jsonEncode({
        'name': name,
        'description': description,
        'permissions': permissions.map((e) => {'permissionId': e}).toList(),
      });

      final response = await post('/v1/admin/roles', body: body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(response.body);
        return CreateAdminRoleModel.fromJson(decoded['data']);
      } else {
        print(response.body);
        return null;
      }
    } catch (e) {
      debugPrint('Create admin role error: $e');
      return null;
    }
  }

  // get all roles
  static Future<List<AllAdminRoleModel>> getAllAdminRoles() async {
    final response = await get('/v1/admin/roles');

    print("RAW RESPONSE BODY: ${response.body}");

    if (response.statusCode != 200) return [];

    final body = jsonDecode(response.body);

    // API structure: data -> result
    final List? result = body["data"]?["result"];

    if (result == null) {
      print("API returned null result");
      return [];
    }

    return result
        .map<AllAdminRoleModel>((e) => AllAdminRoleModel.fromJson(e))
        .toList();
  }

  // delete role by ID
  static Future<bool> deleteAdminRole(String roleId) async {
    try {
      final response = await delete('/v1/admin/roles/$roleId');

      if (response.statusCode == 200 || response.statusCode == 204) {
        print("Role deleted successfully");
        return true;
      } else {
        print("Delete failed: ${response.body}");
        return false;
      }
    } catch (e) {
      debugPrint("Delete role error: $e");
      return false;
    }
  }

  // create new admin
  static Future<CreateAdminModel?> createAdmin({
    required String code,
    required String phoneNumber,
    required String firstName,
    required String lastName,
    required String email,
    required String roleId,
    required String avatarUrl,
  }) async {
    try {
      final body = jsonEncode({
        'code': code,
        'phoneNumber': phoneNumber,
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'roleId': roleId,
        'avatarUrl': avatarUrl,
      });

      final response = await post('/v1/admin/users', body: body);

      final decoded = jsonDecode(response.body);
      final message = decoded["message"] ?? "Something went wrong";

      if (response.statusCode == 200 || response.statusCode == 201) {
        MessageTrapper(success: true, message: message);
        apiMessage = message;
        return CreateAdminModel.fromJson(decoded['data']);
      } else {
        print(response.body);
        MessageTrapper(success: false, message: message);
        apiMessage = message;
        return null;
      }
    } catch (e) {
      debugPrint('Create admin error: $e');
      return null;
    }
  }

  // get all admin users
  static Future<List<AdminUserModel>> getAllAdmin() async {
    final response = await get('/v1/admin/users');

    print("RAW RESPONSE BODY: ${response.body}");

    if (response.statusCode != 200) return [];

    final body = jsonDecode(response.body);

    // API structure: data -> result
    final List? result = body["data"]?["result"];

    if (result == null) {
      print("API returned null result");
      return [];
    }

    return result
        .map<AdminUserModel>((e) => AdminUserModel.fromJson(e))
        .toList();
  }

  // get an admin by ID
  static Future<AdminUserModel?> getAdminWithID(String adminId) async {
    try {
      final response = await get('/v1/admin/users/$adminId');

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);

        final data = body['data'];

        return AdminUserModel.fromJson(data);
      } else {
        print("Fetch admin failed: ${response.body}");
        return null;
      }
    } catch (e) {
      debugPrint("Get admin error: $e");
      return null;
    }
  }

  // get admin settings
  static Future<AdminSettingModel?> fetchAdminSettings() async {
    try {
      final response = await get('/v1/admin/settings');

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final data = body['data'];

        return AdminSettingModel.fromJson(data);
      } else {
        print('Fetch admin settings failed: ${response.body}');
        return null;
      }
    } catch (e) {
      debugPrint('Get settings error: $e');
      return null;
    }
  }
  // static Future<AdminSettingModel?> fetchAdminSettings() async {
  //   try {
  //     final response = await get('/v1/admin/settings');

  //     print("STATUS CODE: ${response.statusCode}");
  //     print("BODY: ${response.body}");

  //     final data = jsonDecode(response.body);

  //     if (response.statusCode == 200 && data["data"] != null) {
  //       return AdminSettingModel.fromJson(data["data"]);
  //     }

  //     if (response.statusCode == 403) {
  //       throw Exception("You do not have permission to view settings");
  //     }

  //     return null;
  //   } catch (e) {
  //     throw Exception("Error fetching admin settings: $e");
  //   }
  // }

  // update admin settings
  static Future<void> updateAdminSettings(AdminSettingModel settings) async {
    final response = await patch(
      '/v1/admin/settings',
      body: jsonEncode(settings.toJson()),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception("Failed to update settings");
    }
  }

  // Resend setup email of an admin by ID
  static Future<AdminUserModel?> resendAdminSetupEmail(String adminId) async {
    try {
      final response = await patch(
        '/v1/admin/users/$adminId/resend-setup-email',
        body: '',
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);

        final data = body['data'];

        return AdminUserModel.fromJson(data);
      } else {
        print("Unable to resend setup email: ${response.body}");
        return null;
      }
    } catch (e) {
      debugPrint("Get admin error: $e");
      return null;
    }
  }

  // Save Permission ID
  static Future<void> saveRoleID(String roleId) async =>
      _storage.write(key: _RoleIdKey, value: roleId);

  static Future<String?> getRoleId() async => _storage.read(key: _RoleIdKey);

  /// ADMIN USER CACHE
  //   static Future<void> saveUserID(AdminUserModel userID) async =>
  //       _storage.write(key: _userIDKey, value: jsonEncode(userID.toJson()));

  //   static Future<AdminUserModel?> getUserID() async {
  //     final data = await _storage.read(key: _userIDKey);
  //     if (data == null) return null;
  //     return AdminUserModel.fromJson(jsonDecode(data));
  //   }

  //Generate Employee ID or code
  static generateEmployeeId() async {
    try {
      final random = Random();

      // generates 6 random digits
      final number = random.nextInt(90000) + 10000;
      print(number);

      return 'A$number';
    } catch (e) {
      debugPrint('Generating EmployeeId Failed');
      return null;
    }
  }
}

// class ApiClient {
//   static const baseUrl = "https://api.staging.likeminds.xorto.app";

//   /// GET request with token
//   static Future<http.Response> get(String endpoint) async {
//     final token = await AuthService.getToken();

//     return http.get(
//       Uri.parse("$baseUrl$endpoint"),
//       headers: {
//         "Content-Type": "application/json",
//         "Authorization": "Bearer $token",
//       },
//     );
//   }

//   /// POST request with token
//   static Future<http.Response> post(
//     String endpoint,
//     Map<String, dynamic> body,
//   ) async {
//     final token = await AuthService.getToken();

//     return http.post(
//       Uri.parse("$baseUrl$endpoint"),
//       headers: {
//         "Content-Type": "application/json",
//         "Authorization": "Bearer $token",
//       },
//       body: body,
//     );
//   }

//   /// Helper to check if token has expired and redirect to login page
//   static Future<void> handleResponse(http.Response response) async {
//     if (response.statusCode == 401) {
//       await AuthService.logout();
//       throw Exception("Session expired. Login again.");
//     }
//   }

//   static Future<AdminModel> fetchCurrentAdmin() async {
//     final response = await ApiClient.get("/v1/admin/auth/me");

//     final data = jsonDecode(response.body);

//     return AdminModel.fromJson(data["data"]);
//   }

//   static Future<Map<String, dynamic>> getCurrentAdmin() async {
//     final response = await ApiClient.get("/v1/admin/auth/me");

//     if (response.statusCode == 200) {
//       final body = jsonDecode(response.body);
//       return body["data"]; // your API wraps result in data
//     } else {
//       throw Exception("Failed to fetch admin data");
//     }
//   }
// }
