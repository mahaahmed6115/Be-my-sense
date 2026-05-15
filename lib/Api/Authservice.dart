import 'package:http/http.dart' as http;
import 'dart:convert';
import 'api_constants.dart';

class AuthService {
  Future<http.Response> register(
    String fullName,
    String email,
    String phone,
    String password,
  ) async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.registerEndpoint}',
    );

    return await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "full_name": fullName,
        "email": email,
        "phone": phone,
        "password": password,
      }),
    );
  }

  Future<http.StreamedResponse> uploadFile(
    String filePath,
    String token,
  ) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.uploadEndpoint}/1'),
    );

    request.headers.addAll({'Authorization': 'Bearer $token'});

    request.files.add(await http.MultipartFile.fromPath('file', filePath));

    return await request.send();
  }

  Future<http.Response> getCloudFiles(String token) async {
    final url = Uri.parse('${ApiConstants.baseUrl}/cloudfile');
    return await http.get(url, headers: {'Authorization': 'Bearer $token'});
  }

  Future<http.Response> deleteCloudFile(int fileId, String token) async {
    final url = Uri.parse('${ApiConstants.baseUrl}/cloudfile/$fileId');
    return await http.delete(url, headers: {'Authorization': 'Bearer $token'});
  }

  Future<http.Response> login(String email, String password) async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.loginEndpoint}',
    );

    return await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );
  }
}
