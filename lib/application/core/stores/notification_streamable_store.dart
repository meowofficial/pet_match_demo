abstract interface class NotificationStreamableStore<N> {
  Stream<N> get asyncNotificationStream;

  Stream<N> get syncNotificationStream;

  void publishNotification(N notification);
}
