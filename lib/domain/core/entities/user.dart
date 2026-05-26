import 'package:equatable/equatable.dart';

import 'base_entity.dart';

class User extends BaseEntity<UserSnapshot> {
  User({
    required String uuid,
    required int? id,
  }) : _id = id,
       _uuid = uuid;

  final String _uuid;
  int? _id;

  int? get id => _id;

  String get uuid => _uuid;

  @override
  UserSnapshot get snapshot {
    return UserSnapshot(
      id: _id,
      uuid: _uuid,
    );
  }

  void changeId({
    required int id,
  }) {
    _id = id;

    emitUpdate();
  }
}

class UserSnapshot with EquatableMixin {
  const UserSnapshot({
    required this.id,
    required this.uuid,
  });

  final int? id;
  final String uuid;

  @override
  List<Object?> get props {
    return [
      id,
      uuid,
    ];
  }
}
