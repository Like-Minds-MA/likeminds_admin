import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:likeminds_admin/constant/api/api_client.dart';
import 'package:likeminds_admin/models/admin_models/admin_info_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:html' as html;

class AuthService {
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = "auth_token";
  static const _adminKey = "admin";
  static const _roleIDKey = 'roleId';

  /// LOGIN
  ///
  static Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(
          "https://api.staging.likeminds.xorto.app/v1/admin/auth/login",
        ),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      final body = jsonDecode(response.body);

      print("LOGIN RESPONSE: ${response.body}");

      final message = body["message"] ?? "Something went wrong";

      /// 2FA REQUIRED
      if (response.statusCode == 422) {
        return LoginResponse(
          success: false,
          requires2FA: true,
          message: message,
        );
      }

      /// LOGIN FAILED
      if (response.statusCode != 200 && response.statusCode != 201) {
        return LoginResponse(
          success: false,
          requires2FA: false,
          message: message,
        );
      }

      final data = body["data"];

      final token = data["accessToken"];

      if (token == null) {
        return LoginResponse(
          success: false,
          requires2FA: false,
          message: "Access token missing",
        );
      }

      await saveToken(token);

      final admin = await ApiClient.fetchCurrentAdmin();

      await saveAdmin(admin);

      return LoginResponse(
        success: true,
        requires2FA: false,
        message: message,
        admin: admin,
      );
    } catch (e) {
      return LoginResponse(
        success: false,
        requires2FA: false,
        message: e.toString(),
      );
    }
  }
  // static Future<AdminModel?> login({
  //   required String email,
  //   required String password,
  // }) async {
  //   try {
  //     final response = await http.post(
  //       Uri.parse(
  //         "https://api.staging.likeminds.xorto.app/v1/admin/auth/login",
  //       ),
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode({"email": email, "password": password}),
  //     );

  //     if (response.statusCode != 200) return null;

  //     final data = jsonDecode(response.body);

  //     final token = data["data"]?["accessToken"];
  //     //final roleID = data['data']['admin']['roleId'];
  //     if (token == null) return null;
  //     //if (roleID == null) return null;

  //     // final currentAdmin = await AuthService.getAdmin();
  //     // final superAdminId = currentAdmin?.role.id;

  //     await saveToken(token);
  //     //await saveRoleID(superAdminId!);

  //     /// fetch admin
  //     final admin = await ApiClient.fetchCurrentAdmin();

  //     /// save admin
  //     await saveAdmin(admin);

  //     return admin;
  //   } catch (e) {
  //     return null;
  //   }
  // }

  /// TOKEN
  static Future<void> saveToken(String token) async =>
      _storage.write(key: _tokenKey, value: token);

  static Future<String?> getToken() async => _storage.read(key: _tokenKey);

  static Future<bool> isLoggedIn() async => (await getToken()) != null;

  /// ADMIN CACHE
  static Future<void> saveAdmin(AdminModel admin) async =>
      _storage.write(key: _adminKey, value: jsonEncode(admin.toJson()));

  static Future<AdminModel?> getAdmin() async {
    final data = await _storage.read(key: _adminKey);
    if (data == null) return null;
    return AdminModel.fromJson(jsonDecode(data));
  }

  /// LOGOUT
  static Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _adminKey);
    await _storage.delete(key: _roleIDKey);
    await _storage.deleteAll(); // safer

    SetupSession.clear();
  }

  // SAVE ROLEID
  // static Future<void> saveRoleID(String roleID) async =>
  //     _storage.write(key: _roleIDKey, value: roleID);
  // static Future<String?> getRoleID() async => _storage.read(key: _roleIDKey);
}

// setup_session.dart

class SetupSession {
  static const _uidKey = 'setup_uid';
  static const _tokenKey = 'setup_token';

  static void save(String uid, String token) {
    html.window.sessionStorage[_uidKey] = uid;
    html.window.sessionStorage[_tokenKey] = token;
  }

  static String? get uid => html.window.sessionStorage[_uidKey];
  static String? get token => html.window.sessionStorage[_tokenKey];

  static void clear() {
    html.window.sessionStorage.remove(_uidKey);
    html.window.sessionStorage.remove(_tokenKey);
  }
}
