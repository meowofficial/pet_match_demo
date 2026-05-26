import 'package:fpdart/fpdart.dart';

extension OptionX<S> on Option<S> {
  S asSome() {
    return fold(
      () => throw UnimplementedError(),
      (s) => s,
    );
  }
}
