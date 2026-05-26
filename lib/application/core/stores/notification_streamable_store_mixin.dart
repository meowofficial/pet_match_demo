import 'dart:async';

import 'package:meta/meta.dart';

import '../../../common/disposable.dart';
import 'notification_streamable_store.dart';

mixin NotificationStreamableStoreMixin<N> implements NotificationStreamableStore<N>, Disposable {
  @protected
  final asyncNotificationStreamController = StreamController<N>.broadcast(sync: false);

  @protected
  final syncNotificationStreamController = StreamController<N>.broadcast(sync: true);

  @override
  Stream<N> get asyncNotificationStream => asyncNotificationStreamController.stream;

  @override
  Stream<N> get syncNotificationStream => syncNotificationStreamController.stream;

  @override
  @protected
  void publishNotification(N notification) {
    syncNotificationStreamController.add(notification);
    asyncNotificationStreamController.add(notification);
  }

  @mustCallSuper
  @override
  void dispose() {
    syncNotificationStreamController.close();
    asyncNotificationStreamController.close();
  }
}
