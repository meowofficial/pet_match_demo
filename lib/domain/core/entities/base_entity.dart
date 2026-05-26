import 'dart:async';

import 'package:meta/meta.dart';

import 'entity.dart';

abstract class BaseEntity<S> implements Entity<S> {
  BaseEntity();

  @protected
  final snapshotStreamController = StreamController<S>.broadcast(sync: false);

  @protected
  final syncSnapshotStreamController = StreamController<S>.broadcast(sync: true);

  @override
  Stream<S> get asyncSnapshotStream => snapshotStreamController.stream;

  @override
  Stream<S> get syncSnapshotStream => syncSnapshotStreamController.stream;

  @override
  @protected
  void emitUpdate() {
    syncSnapshotStreamController.add(snapshot);
    snapshotStreamController.add(snapshot);
  }

  @mustCallSuper
  @override
  void dispose() {
    snapshotStreamController.close();
    syncSnapshotStreamController.close();
  }
}
