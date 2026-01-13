import 'package:mixinenum/features/user/data/datasources/user_api_service.dart';
import 'package:mixinenum/features/user/domain/entities/user.dart';
import 'package:mixinenum/features/user/domain/repo/user_repo.dart';

class UserRepoImpl implements UserRepo {
  final UserApiService apiService;
  UserRepoImpl(this.apiService);
  @override
  Future<List<User>> getUsers({int? page, int? limit}) async {
    return await apiService.fetchUsers(page: page, limit: limit);
  }

  @override
  Future<User> getUserById(int id) async {
    final data = await apiService.fetchUser(id);
    return User.fromMap(data); //convert api json to user entity
  }
}
