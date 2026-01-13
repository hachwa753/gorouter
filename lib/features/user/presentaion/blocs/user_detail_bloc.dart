import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mixinenum/features/user/domain/repo/user_repo.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_event.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_state.dart';

class UserDetailBloc extends Bloc<UserEvent, UserState> {
  final UserRepo repo;
  UserDetailBloc(this.repo) : super(UserByIdInitial()) {
    on<FetchUserById>(_userDetailById);
  }

  void _userDetailById(FetchUserById event, Emitter<UserState> emit) async {
    emit(UserByIdLoading());

    try {
      final user = await repo.getUserById(event.id);
      emit(UserByIdLoaded(user));
    } catch (e) {
      emit(UserByIdError(e.toString()));
    }
  }
}
