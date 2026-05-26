import 'package:injectable/injectable.dart';

import '../../../../../domain/core/entities/user.dart';
import '../../../../core/stores/base_store.dart';
import '../user_store.dart';

@LazySingleton(as: UserStore)
class UserStoreImpl extends BaseStore<UserStoreState> implements UserStore {
  UserStoreImpl();

  @override
  void initialize({
    required User user,
  }) {
    final initialState = UserStoreState(
      user: user,
    );

    initializeState(initialState);
  }

  @override
  void updateWith({
    User Function()? user,
  }) {
    final updatedState = state.copyWith(
      user: user,
    );

    emit(updatedState);
  }
}
