import 'package:meta/meta.dart';

import 'observable.dart';

mixin ObservableMixin<T> implements Observable<T> {
  final _observers = <T>{};

  @override
  @protected
  Iterable<T> get observers => _observers;

  @override
  void addObserver(T observer) => _observers.add(observer);

  @override
  void removeObserver(T observer) => _observers.remove(observer);

  @protected
  void notifyObservers(void Function(T observer) action) {
    for (final observer in _observers) {
      action(observer);
    }
  }
}
