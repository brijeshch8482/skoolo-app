import '../../../core/services/api_service.dart';
import '../../../core/network/api_endpoints.dart';

class StudentsRemoteDataSource {
  final ApiService _apiService = ApiService();

  Future<Map<String, dynamic>> fetchMyStudent() async {
    return await _apiService.get(ApiEndpoints.myStudent);
  }

}
