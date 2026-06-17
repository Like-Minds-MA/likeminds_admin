import 'dart:convert';
import 'package:http/http.dart' as ApiClient;

class GetAutAdmin {
  static Future<List<dynamic>> getAdmin() async {
    final response = await ApiClient.get(Uri.parse('/v1/admin/auth/me'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print(data['data']);
      return data["data"];
    } else {
      throw Exception("Failed to fetch users");
    }
  }
}
