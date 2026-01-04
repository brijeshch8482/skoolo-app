import '../network/api_client.dart';

class ApiService {
  final ApiClient _client = ApiClient();

  Future<dynamic> get(String endpoint) async {
    final response = await _client.get(endpoint);
    return response.data;
  }

  Future<dynamic> post(
      String endpoint, Map<String, dynamic> body) async {
    final response = await _client.post(endpoint, body);
    return response.data;
  }
}
