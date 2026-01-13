import 'package:mixinenum/features/user/domain/entities/user.dart';

abstract class UserState {}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final List<User> users;
  final bool hasReachedMax;
  UserLoaded(this.users, {this.hasReachedMax = false});
}

class UserError extends UserState {
  final String msz;
  UserError(this.msz);
}

class UserByIdInitial extends UserState {}

class UserByIdLoading extends UserState {}

class UserByIdLoaded extends UserState {
  final User user;
  UserByIdLoaded(this.user);
}

class UserByIdError extends UserState {
  final String msz;
  UserByIdError(this.msz);
}
