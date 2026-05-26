abstract interface class Observable<T> {
  Iterable<T> get observers;

  void addObserver(T observer);

  void removeObserver(T observer);
}
