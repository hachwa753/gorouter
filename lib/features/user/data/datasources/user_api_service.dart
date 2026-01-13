import 'package:mixinenum/core/network/dio_client.dart';
import 'package:mixinenum/features/user/domain/entities/user.dart';

class UserApiService {
  final DioClient _client = DioClient();

  Future<List<User>> fetchUsers({int? page, int? limit}) async {
    try {
      final response = await _client.dio.get(
        '/users',
        queryParameters: {
          if (page != null) '_page': page,
          if (limit != null) '_limit': limit,
        },
      );
      List data = response.data;
      return data.map((e) => User.fromMap(e)).toList();
    } catch (e) {
      throw Exception('failes');
    }
  }

  Future<Map<String, dynamic>> fetchUser(int id) async {
    final response = await _client.dio.get('/users/$id');
    return response.data;
  }
}
