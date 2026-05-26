import 'package:meta/meta.dart';

import '../../../common/disposable.dart';
import '../../../common/stream/snapshot_streamable.dart';

abstract interface class Entity<S> implements SnapshotStreamable<S>, Disposable {
  @protected
  void emitUpdate();
}
