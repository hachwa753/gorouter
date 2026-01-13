abstract class UserEvent {}

class FetchUsersEvent extends UserEvent {}

class FetchUserById extends UserEvent {
  final int id;

  FetchUserById(this.id);
}
