import 'dart:async';

import 'package:meta/meta.dart';

import '../../../common/disposable.dart';
import '../../../common/stream/state_streamable.dart';

abstract class BaseStore<S> implements StateStreamable<S>, Disposable {
  BaseStore();

  var _initialized = false;
  late S _state;

  @protected
  final asyncStateStreamController = StreamController<S>.broadcast(sync: false);

  @protected
  final syncStateStreamController = StreamController<S>.broadcast(sync: true);

  @override
  S get state {
    _ensureInitialized();
    return _state;
  }

  bool get initialized => _initialized;

  @override
  Stream<S> get asyncStateStream => asyncStateStreamController.stream;

  @override
  Stream<S> get syncStateStream => syncStateStreamController.stream;

  @protected
  void initializeState(S state) {
    _state = state;
    _initialized = true;
  }

  @protected
  void emit(S state) {
    _ensureInitialized();
    _state = state;
    syncStateStreamController.add(state);
    asyncStateStreamController.add(state);
  }

  void _ensureInitialized() {
    if (!_initialized) {
      throw StateError('Not initialized $runtimeType');
    }
  }

  @mustCallSuper
  @override
  void dispose() {
    asyncStateStreamController.close();
    syncStateStreamController.close();
  }
}
