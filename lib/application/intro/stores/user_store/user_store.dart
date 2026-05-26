import '../../../../common/disposable.dart';
import '../../../../common/stream/state_streamable.dart';
import '../../../../domain/core/entities/user.dart';

abstract interface class UserStore implements StateStreamable<UserStoreState>, Disposable {
  void initialize({
    required User user,
  });

  void updateWith({
    User Function()? user,
  });
}

class UserStoreState {
  const UserStoreState({
    required this.user,
  });

  final User user;

  UserStoreState copyWith({
    User Function()? user,
  }) {
    return UserStoreState(
      user: user == null ? this.user : user(),
    );
  }
}
