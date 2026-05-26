import 'dart:async';

import 'package:meta/meta.dart';

import '../../../common/disposable.dart';
import 'update_streamable.dart';

mixin UpdateStreamableCubitMixin implements AsyncUpdateStreamable, Disposable {
  @protected
  final asyncUpdateStreamController = StreamController<void>.broadcast(sync: false);

  @override
  Stream<void> get asyncUpdateStream => asyncUpdateStreamController.stream;

  @protected
  void emitUpdate() {
    asyncUpdateStreamController.add(null);
  }

  @mustCallSuper
  @override
  void dispose() {
    asyncUpdateStreamController.close();
  }
}
