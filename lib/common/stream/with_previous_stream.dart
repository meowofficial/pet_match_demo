import 'dart:async';

class WithPreviousStreamTransformer<T> extends StreamTransformerBase<T, (T, T?)> {
  WithPreviousStreamTransformer({
    this.seed,
  });

  final T? seed;

  @override
  Stream<(T, T?)> bind(Stream<T> stream) async* {
    var last = seed;

    await for (final current in stream) {
      yield (current, last);
      last = current;
    }
  }
}

extension WithPreviousStreamExtension<T> on Stream<T> {
  Stream<(T, T?)> get withPrevious {
    return cast<T>().transform(WithPreviousStreamTransformer());
  }

  Stream<(T, T)> withPreviousSeeded(T seed) {
    return cast<T>().transform(WithPreviousStreamTransformer(seed: seed)).cast<(T, T)>();
  }
}

// import 'dart:async';
//
// class _WithPreviousStream<T> extends Stream<(T, T?)> {
//   _WithPreviousStream(Stream<T> source, [T? seed]) {
//     _lastValue = seed;
//
//     _subscription = source.listen(
//           (value) {
//         _controller.add((value, _lastValue));
//         _lastValue = value;
//       },
//       onDone: () {
//         _subscription.cancel();
//         _controller.close();
//       },
//       onError: _controller.addError,
//     );
//   }
//
//   final _controller = StreamController<(T, T?)>.broadcast();
//
//   late final StreamSubscription<T> _subscription;
//
//   T? _lastValue;
//
//   @override
//   StreamSubscription<(T, T?)> listen(
//       void Function((T, T?) event)? onData, {
//         Function? onError,
//         void Function()? onDone,
//         bool? cancelOnError,
//       }) {
//     return _controller.stream.listen(
//       onData,
//       onError: onError,
//       onDone: onDone,
//       cancelOnError: cancelOnError,
//     );
//   }
// }
//
// extension WithPreviousStreamExtension<T> on Stream<T> {
//   Stream<(T, T?)> get withPrevious => _WithPreviousStream(this);
//
//   Stream<(T, T)> withPreviousSeeded(T seed) => _WithPreviousStream(this, seed).cast();
// }
