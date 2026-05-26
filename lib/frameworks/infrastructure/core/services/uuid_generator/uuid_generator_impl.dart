import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../../../../../common/uuid_generator.dart';

@LazySingleton(as: UuidGenerator)
class UuidGeneratorImpl implements UuidGenerator {
  const UuidGeneratorImpl();

  Uuid get _uuid => const Uuid();

  @override
  String generateUuid() {
    return _uuid.v4();
  }
}
