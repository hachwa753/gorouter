import 'package:mixinenum/features/user/domain/entities/user.dart';

abstract class UserRepo {
  Future<List<User>> getUsers({int? page, int? limit});

  Future<User> getUserById(int id);
}
