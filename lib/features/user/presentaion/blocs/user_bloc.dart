import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mixinenum/features/user/domain/entities/user.dart';
import 'package:mixinenum/features/user/domain/repo/user_repo.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_event.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepo repo;
  int currentPage = 1;
  final int pageSize = 5;

  bool isFetching = false;
  bool hasReachedMax = false;

  List<User> allUsers = [];

  UserBloc(this.repo) : super(UserInitial()) {
    on<FetchUsersEvent>(_fetchAllUsers);
  }

  void _fetchAllUsers(FetchUsersEvent event, Emitter<UserState> emit) async {
    if (isFetching || hasReachedMax) return;
    isFetching = true;
    if (currentPage == 1) {
      emit(UserLoading());
    }
    try {
      final users = await repo.getUsers(page: currentPage, limit: pageSize);
      if (users.isEmpty) {
        hasReachedMax = true;
      } else {
        allUsers.addAll(users);
        currentPage++;
      }
      emit(UserLoaded(List.from(allUsers), hasReachedMax: hasReachedMax));
    } catch (e) {
      emit(UserError(e.toString()));
    }
    isFetching = false;
  }
}
